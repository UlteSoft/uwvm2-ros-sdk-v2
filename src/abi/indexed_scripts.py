"""Exact, unbuffered indexed calls for interpreters with an embedding-supplied carrier.

A carrier receives (operation, *wasm_arguments) and returns the u32 status.
It must dispatch in the calling module. The ordinary byte-string carrier is
deliberately separate: it has no way to represent secondary-memory offsets.
"""
from __future__ import annotations

import json
from pathlib import Path


def record_names(summary):
    records = [row["name"] for rows in summary["ops_by_domain"].values()
               for row in rows if row["kind"] == "carrier"]
    registry = Path(__file__).resolve().parents[1] / "platform/platform_contracts.json"
    for platform in json.loads(registry.read_bytes())["platforms"].values():
        records.extend(f"{platform['ident']}.{op}" for op in platform["host_imports"]
                       if op not in ("version", "profile"))
    if len(records) != len(set(records)):
        raise ValueError("ambiguous indexed operation")
    return sorted(records)


def indexed_script(lang, summary):
    names = record_names(summary)
    if lang == "lua":
        entries = ",\n    ".join(f'["{s}"]=true' for s in names)
    elif lang in ("r", "php", "ruby"):
        entries = ",\n    ".join(json.dumps(s) for s in names)
    elif lang == "cl":
        entries = "\n    ".join(json.dumps(s) for s in names)
    else:
        entries = "\n    ".join(names)
    return BINDINGS[lang].strip("\n").replace("@RECORDS@", entries)


BINDINGS = {
    "lua": r'''
local indexed_records = {
    @RECORDS@
}
local indexed_carrier
function M.set_indexed_carrier(fn) indexed_carrier = fn end
local function indexed_uint(n, limit)
    if type(n) == "number" then
        if math.type and math.type(n) == "integer" then
            if n < 0 then return false end
            n = tostring(n)
        elseif n >= 0 and n <= 9007199254740991 and n == math.floor(n) then
            n = string.format("%.0f", n)
        else return false end
    end
    return type(n) == "string" and (n == "0" or n:match("^[1-9][0-9]*$"))
        and (#n < #limit or (#n == #limit and n <= limit))
end
function M.call_raw_at(op, ...)
    local opening = op == "capability.open"
    local n = select("#", ...)
    if (not opening and not indexed_records[op]) or n ~= (opening and 4 or 7) then return 22 end
    for i = 1, n do
        if not indexed_uint(select(i, ...), i == (opening and 1 or 2) and "4294967295" or "18446744073709551615") then return 22 end
    end
    if not indexed_carrier then return 95 end
    return indexed_carrier(op, ...)
end
''',
    "cl": r'''
(defparameter *indexed-carrier* nil)
(defparameter *indexed-records*
  (let ((ops (make-hash-table :test #'equal)))
    (dolist (name '(@RECORDS@) ops) (setf (gethash name ops) t))))
(defun set-indexed-carrier (fn) (setf *indexed-carrier* fn))
(defun call-raw-at (op &rest args)
  (let ((opening (equal op "capability.open")))
    (cond ((or (not (or opening (gethash op *indexed-records*)))
               (/= (length args) (if opening 4 7))
               (loop for arg in args for i from 0
                     thereis (not (typep arg (if (= i (if opening 0 1))
                                                 '(unsigned-byte 32) '(unsigned-byte 64)))))) 22)
          (*indexed-carrier* (apply *indexed-carrier* op args))
          (t 95))))
''',
    "perl": r'''
my %indexed_records = map { $_ => 1 } qw(
    @RECORDS@
);
my $indexed_carrier;
sub set_indexed_carrier { $indexed_carrier = shift; }
sub call_raw_at {
    my ($op, @args) = @_;
    return 22 unless defined($op) && !ref($op);
    my $opening = $op eq 'capability.open';
    return 22 unless ($opening || exists $indexed_records{$op}) && @args == ($opening ? 4 : 7);
    for my $i (0 .. $#args) {
        my $n = $args[$i];
        my $limit = $i == ($opening ? 0 : 1) ? '4294967295' : '18446744073709551615';
        return 22 unless defined($n) && !ref($n) && $n =~ /\A(?:0|[1-9][0-9]*)\z/;
        return 22 if length($n) > length($limit) || (length($n) == length($limit) && $n gt $limit);
    }
    return $indexed_carrier ? $indexed_carrier->($op, @args) : 95;
}
''',
    "php": r'''
    private const INDEXED_RECORDS = [
    @RECORDS@
    ];
    private static $indexedCarrier = null;
    public static function setIndexedCarrier(?callable $fn): void { self::$indexedCarrier = $fn; }
    public static function callRawAt($op, ...$args): int {
        $opening = $op === "capability.open";
        if ((!$opening && !in_array($op, self::INDEXED_RECORDS, true)) ||
            count($args) !== ($opening ? 4 : 7)) return 22;
        foreach ($args as $i => $n) {
            if (!is_int($i) || (!is_int($n) && !is_string($n))) return 22;
            $limit = $i === ($opening ? 0 : 1) ? '4294967295' : '18446744073709551615';
            $s = (string)$n;
            if (!preg_match('/\A(?:0|[1-9][0-9]*)\z/', $s) || strlen($s) > strlen($limit) ||
                (strlen($s) === strlen($limit) && strcmp($s, $limit) > 0)) return 22;
        }
        return self::$indexedCarrier ? (self::$indexedCarrier)($op, ...$args) : 95;
    }
''',
    "r": r'''
uwrosv2_indexed_records <- c(
    @RECORDS@
)
uwrosv2_indexed_carrier <- NULL
uwrosv2_set_indexed_carrier <- function(fn) uwrosv2_indexed_carrier <<- fn
uwrosv2_uint_fits <- function(x, limit) {
    if (length(x) != 1L || is.object(x) || is.na(x)) return(FALSE)
    if (is.numeric(x)) return(is.finite(x) && x >= 0 && x == floor(x) &&
        x <= if (nchar(limit) == 10L) 4294967295 else 9007199254740991)
    if (!is.character(x) || !grepl("^(0|[1-9][0-9]*)$", x)) return(FALSE)
    if (nchar(x) != nchar(limit)) return(nchar(x) < nchar(limit))
    d <- utf8ToInt(x) - utf8ToInt(limit)
    all(d == 0L) || d[which(d != 0L)[1L]] < 0L
}
uwrosv2_call_raw_at <- function(op, ...) {
    opening <- identical(op, "capability.open")
    a <- unname(list(...))
    if (!is.character(op) || length(op) != 1L || (!opening && !op %in% uwrosv2_indexed_records) ||
        length(a) != (if (opening) 4L else 7L)) return(22L)
    for (i in seq_along(a)) {
        limit <- if (i == (if (opening) 1L else 2L)) "4294967295" else "18446744073709551615"
        if (!uwrosv2_uint_fits(a[[i]], limit)) return(22L)
    }
    if (is.null(uwrosv2_indexed_carrier)) return(95L)
    do.call(uwrosv2_indexed_carrier, c(list(op), a))
}
''',
    "ruby": r'''
  INDEXED_RECORDS = [
    @RECORDS@
  ].to_h { |s| [s, true] }.freeze
  def self.set_indexed_carrier(&blk)
    @indexed_carrier = blk
  end
  def self.call_raw_at(op, *args)
    opening = op == "capability.open"
    return 22 unless (opening || INDEXED_RECORDS.key?(op)) && args.length == (opening ? 4 : 7)
    args.each_with_index do |n, i|
      bits = i == (opening ? 0 : 1) ? 32 : 64
      return 22 unless n.is_a?(Integer) && n >= 0 && n.bit_length <= bits
    end
    @indexed_carrier ? @indexed_carrier.call(op, *args) : 95
  end
''',
    "tcl": r'''
    variable indexed_records {
    @RECORDS@
    }
    variable indexed_carrier {}
    proc set_indexed_carrier {fn} { variable indexed_carrier; set indexed_carrier $fn }
    proc call_raw_at {op args} {
        variable indexed_carrier
        variable indexed_records
        set opening [expr {$op eq "capability.open"}]
        if {(!$opening && $op ni $indexed_records) || [llength $args] != ($opening ? 4 : 7)} {return 22}
        set i 0
        foreach n $args {
            set limit [expr {$i == ($opening ? 0 : 1) ? 4294967295 : 18446744073709551615}]
            if {[string length $n] > 20 || ![regexp {^(0|[1-9][0-9]*)$} $n] || $n > $limit} {return 22}
            incr i
        }
        if {![llength $indexed_carrier]} {return 95}
        return [uplevel #0 [list {*}$indexed_carrier $op {*}$args]]
    }
''',
}
