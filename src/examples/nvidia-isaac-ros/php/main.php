<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/nvidia-isaac-ros/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 0) !== [2]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 1, 1) !== [128, 2, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 1, 1) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 2, 128]);
