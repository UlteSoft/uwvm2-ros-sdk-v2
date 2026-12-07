<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/unitree/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 3, 0) !== [85]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 3, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 4, 0) !== [30, 251, 255, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 4, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 5, 0) !== [42, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 5, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 8, 1) !== [140, 15]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 8, 1) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 85, 255, 255, 251, 30, 0, 42, 0, 0, 0, 0, 0, 0, 15, 140, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]);
