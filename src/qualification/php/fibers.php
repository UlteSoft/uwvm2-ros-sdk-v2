<?php
declare(strict_types=1);

/** Check suspended stack state, resumption, unwinding, and repeated reuse. */
function check(bool $condition, string $operation): void
{
    if (!$condition) {
        throw new RuntimeException($operation);
    }
}

$closed = 0;
for ($n = 1; $n <= 8; ++$n) {
    $inner = new Fiber(static function (int $value) use (&$closed): int {
        try {
            $delta = Fiber::suspend($value);
            return $value + $delta;
        } finally {
            ++$closed;
        }
    });
    $outer = new Fiber(static function () use ($inner, $n): int {
        $reply = Fiber::suspend($inner->start($n));
        $inner->resume($reply);
        return $inner->getReturn();
    });
    check($outer->start() === $n, 'nested suspension');
    $outer->resume(7);
    check($outer->getReturn() === $n + 7 && $closed === $n, 'nested return');
}

$abandoned = new Fiber(static function () use (&$closed): void {
    try {
        Fiber::suspend();
    } finally {
        ++$closed;
    }
});
$abandoned->start();
unset($abandoned);
check($closed === 9, 'suspended stack destruction');
echo "fibers closed=9\n";
