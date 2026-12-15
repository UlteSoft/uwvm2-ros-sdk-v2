"""Stage a replacement ES384 publisher on an isolated signing station.

Synchronous EST simple re-enrollment with a dedicated mTLS client identity,
a pinned direct issuer and its current full CRL. Never changes device approvals.
"""
import argparse
import base64
from datetime import datetime, timezone, timedelta
import json
import os
from pathlib import Path
import sys

if __name__ == "__main__" and not __package__:
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.hazmat.primitives.serialization import Encoding, pkcs7
from cryptography.x509.oid import ExtendedKeyUsageOID, ExtensionOID, NameOID
from robot_state.delivery import commit
from robot_state.relay_https import Channel, arguments, digest
from robot_state.unattended import absolute, check, encode, ownership, positive, private_read


def extension(cert, cls):
    return cert.extensions.get_extension_for_class(cls).value


def public_key(key):
    check(isinstance(key, ec.EllipticCurvePublicKey) and isinstance(key.curve, ec.SECP384R1),
          "P-384 public key required")
    return key.public_bytes(Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)


def issuer_check(root, crl, now):
    root.verify_directly_issued_by(root)
    public_key(root.public_key())
    usage = extension(root, x509.KeyUsage)
    check(root.not_valid_before_utc <= now < root.not_valid_after_utc and
          extension(root, x509.BasicConstraints).ca and usage.key_cert_sign and usage.crl_sign,
          "unusable signing issuer")
    check(crl.issuer == root.subject and crl.is_signature_valid(root.public_key()) and
          crl.next_update_utc and crl.last_update_utc <= now < crl.next_update_utc and
          all(not ext.critical and ext.oid not in (ExtensionOID.DELTA_CRL_INDICATOR,
              ExtensionOID.ISSUING_DISTRIBUTION_POINT) for ext in crl.extensions),
          "expected a current full CRL from the issuer")


def check_leaf(cert, root, crl, now):
    cert.verify_directly_issued_by(root)
    usage = extension(cert, x509.KeyUsage)
    check(len(cert.subject) == 1 and len(cert.subject.get_attributes_for_oid(NameOID.COMMON_NAME)) == 1
          and cert.not_valid_before_utc <= now < cert.not_valid_after_utc <= root.not_valid_after_utc
          and not extension(cert, x509.BasicConstraints).ca and usage.digital_signature
          and not any((usage.key_cert_sign, usage.crl_sign, usage.key_encipherment, usage.data_encipherment,
                       usage.key_agreement, usage.content_commitment))
          and list(extension(cert, x509.ExtendedKeyUsage)) == [ExtendedKeyUsageOID.CODE_SIGNING]
          and crl.get_revoked_certificate_by_serial_number(cert.serial_number) is None
          and all(ext.oid in (ExtensionOID.BASIC_CONSTRAINTS, ExtensionOID.KEY_USAGE,
                              ExtensionOID.EXTENDED_KEY_USAGE, ExtensionOID.AUTHORITY_KEY_IDENTIFIER,
                              ExtensionOID.SUBJECT_KEY_IDENTIFIER) for ext in cert.extensions),
          "invalid publisher signing profile")
    return public_key(cert.public_key())


def prepare(channel, folder, previous, root, crl):
    with ownership(folder) as fd:
        def store(name, data):
            commit(folder, fd, name, data)

        def present(name):
            return os.path.lexists(folder / name)

        store("request.json", encode({"endpoint": channel.binding,
                                      "issuer": digest(root.public_bytes(Encoding.DER)),
                                      "previous": digest(previous.public_bytes(Encoding.DER))}))
        if not present("publisher.key"):
            check(not any(present(n) for n in ("request.der", "publisher.pem", "ready.json")),
                  "incomplete key state")
            key = ec.generate_private_key(ec.SECP384R1())
            store("publisher.key", key.private_bytes(Encoding.PEM, serialization.PrivateFormat.PKCS8,
                                                     serialization.NoEncryption()))
        key = serialization.load_pem_private_key(private_read(folder / "publisher.key"), password=None)
        pub = public_key(key.public_key())
        check(public_key(previous.public_key()) != pub, "replacement key must be fresh")
        if not present("request.der"):
            check(not present("publisher.pem") and not present("ready.json"), "incomplete request state")
            request = x509.CertificateSigningRequestBuilder().subject_name(previous.subject).sign(key, hashes.SHA384())
            store("request.der", request.public_bytes(Encoding.DER))
        der = private_read(folder / "request.der")
        request = x509.load_der_x509_csr(der)
        check(request.is_signature_valid and request.subject == previous.subject
              and public_key(request.public_key()) == pub and not request.extensions, "wrong CSR")
        if present("publisher.pem"):
            leaf = x509.load_pem_x509_certificate(private_read(folder / "publisher.pem"))
        else:
            check(not present("ready.json"), "missing staged certificate")
            reply = channel.post(base64.b64encode(der), "application/pkcs10", "application/pkcs7-mime",
                                 digest(der), est=True)
            certs = pkcs7.load_der_pkcs7_certificates(base64.b64decode(b"".join(reply.split()), validate=True))
            leaf, = [cert for cert in certs if cert != root]
        now = datetime.now(timezone.utc)
        issuer_check(root, crl, now)
        check_leaf(previous, root, crl, now)
        check(check_leaf(leaf, root, crl, now) == pub and leaf.subject == previous.subject and
              leaf.serial_number != previous.serial_number and leaf.not_valid_after_utc > previous.not_valid_after_utc,
              "replacement key, identity or validity mismatch")
        pem = leaf.public_bytes(Encoding.PEM)
        store("publisher.pem", pem)
        ready = {"schema": "wros-renewal/1", "previous": digest(previous.public_bytes(Encoding.DER)),
                 "issuer": digest(root.public_bytes(Encoding.DER)), "csr": digest(der),
                 "certificate_pem": digest(pem), "spki": digest(pub), "expires": leaf.not_valid_after_utc.isoformat()}
        store("ready.json", encode(ready))
        return ready


def renew(channel, state, current, issuer, revocations, renew_before):
    check(positive(renew_before), "renew-before must be positive")
    check(channel.url.path.endswith("/simplereenroll"), "expected simple re-enrollment endpoint")
    previous = x509.load_pem_x509_certificate(private_read(current))
    root = x509.load_pem_x509_certificate(private_read(issuer))
    crl = x509.load_pem_x509_crl(private_read(revocations))
    now = datetime.now(timezone.utc)
    issuer_check(root, crl, now)
    check_leaf(previous, root, crl, now)
    if previous.not_valid_after_utc - now > timedelta(seconds=renew_before):
        return {"status": "not_due"}
    with ownership(state) as fd:
        folder = state / digest(previous.public_bytes(Encoding.DER))
        folder.mkdir(mode=0o700, exist_ok=True)
        os.fsync(fd)
        return {"status": "staged", "candidate": prepare(channel, folder, previous, root, crl)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    arguments(parser)
    for option in ("current", "issuer", "revocations"):
        parser.add_argument("--" + option, type=absolute, required=True)
    parser.add_argument("--renew-before", type=int, required=True, help="seconds before publisher expiry")
    args = parser.parse_args()
    try:
        channel = Channel(args.url, args.tls_root, args.identity, args.key)
        print(json.dumps(renew(channel, args.state, args.current, args.issuer, args.revocations, args.renew_before)))
    except Exception as error:
        print("RENEWAL_FAILED", type(error).__name__, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
