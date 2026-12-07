<?php
declare(strict_types=1);

namespace Billing;

/** Calculate a debit in cents. Credits are sent to a separate ledger. */
function debit(int $quantity): int
{
    if ($quantity < 0) {
        throw new \DomainException('credit');
    }
    return 7 * $quantity;
}
