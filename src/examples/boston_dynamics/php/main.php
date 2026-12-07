<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/boston_dynamics/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 0, 3) !== [0, 0, 0, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 3) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 0, 4) !== [0, 0, 160, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 4) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 0, 5) !== [0, 0, 64, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 5) !== null) exit(1);
}
check(Observation::SAMPLE);
