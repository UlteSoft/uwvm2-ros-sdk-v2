"""Typed native transactions over a deadline-bound driver endpoint commissioned by WrosDeployer."""
import importlib
import time
from kuka import HERE,Kuka,catalog
class Endpoint:
    def __init__(self,key,site=None):
        self.key=key;self.route=catalog(HERE/'routes.json')[key];self.api=Kuka(self.route['version'])
        self.info=self.route['native'];self.claim=None;self.transport=None
        provider=site if site is not None else importlib.import_module('uwros_kuka_site')
        self.claim=provider.open_native_endpoint(key,self.route['sha256'],dict(self.info))
        try:
            from transports import Datagram,Grpc
            protocol=self.info['protocol']
            if protocol=='eac_grpc' and hasattr(self.claim,'channel'):self.transport=Grpc(self.claim.channel,self.info)
            elif protocol in ('fri','rsi','eac_udp') and hasattr(self.claim,'socket'):
                limit=1023 if protocol=='rsi' else 65507
                if protocol=='fri':limit=catalog(HERE/'native_api.json')[self.api.version]['wire'][self.route['type']]['limit']
                self.transport=Datagram(self.claim.socket,self.route['role'],limit)
        except Exception:
            self.claim.close();raise
    def arm_device_watchdog(self,body,deadline):
        return time.monotonic_ns()<deadline and self.claim.arm(self.key,body,deadline)
    def safe_stop(self):
        if self.claim is not None:self.claim.stop(self.key)
    def transact(self,body,deadline):
        if time.monotonic_ns()>=deadline:raise TimeoutError('KUKA transaction deadline')
        req,res=self.route['request'],self.route['response']
        if req:request=self.api._unframe(req,body)
        elif body:raise ValueError('unexpected KUKA request')
        else:request=None
        if not self.claim.authorize(self.key,deadline):raise PermissionError('inactive KUKA site claim')
        if self.info['protocol']=='kss_sdk':
            session=getattr(self.claim,'sdk_session',self.claim)
            result=session.invoke(self.info['symbol'],request,deadline)
            data=b'\0'+self.api.encode(res,result) if res else b''
        else:
            result=(self.transport or self.claim).exchange(body[1:] if req else b'',deadline)
            if res:
                raw=bytes(result);self.api.decode(res,raw);data=b'\0'+raw
            else:
                if result:raise ValueError('unexpected KUKA command result')
                data=b''
        if time.monotonic_ns()>=deadline:raise TimeoutError('expired KUKA result')
        return data
    def close(self):
        if self.transport is not None:self.transport.close()
        if self.claim is not None:self.claim.close()
