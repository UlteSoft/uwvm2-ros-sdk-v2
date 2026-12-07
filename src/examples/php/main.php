<?php
declare(strict_types=1);

require_once __DIR__ . '/lib/charges.php';
require_once __DIR__ . '/lib/../lib/charges.php';

$rows = json_decode('[12,-1,8,5]', true, 512, JSON_THROW_ON_ERROR);
$worker = new Fiber(static function (array $rows): int {
    $total = 0;
    foreach ($rows as $quantity) {
        try {
            $total += Billing\debit($quantity);
        } catch (DomainException $error) {
            Fiber::suspend($error->getMessage());
        }
    }
    return $total;
});
$reason = $worker->start($rows);
$worker->resume();
$total = $worker->getReturn();
if ($reason !== 'credit' || $total !== 175) {
    exit(1);
}
echo json_encode(['reason' => $reason, 'total' => $total], JSON_THROW_ON_ERROR), "\n";
