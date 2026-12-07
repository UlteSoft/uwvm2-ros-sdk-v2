<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/trossen/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 1, 1) !== [41, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 1, 1) !== null) exit(1);
}
check(Observation::SAMPLE);
