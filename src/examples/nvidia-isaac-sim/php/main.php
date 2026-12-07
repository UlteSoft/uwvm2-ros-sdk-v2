<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/nvidia-isaac-sim/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 0) !== [5, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 1, 0) !== [160, 172, 185, 3]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 1, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 5, 3, 185, 172, 160]);
