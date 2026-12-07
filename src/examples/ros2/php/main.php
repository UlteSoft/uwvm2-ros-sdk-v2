<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/ros2/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 0) !== [254, 255, 255, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 1, 0) !== [0, 163, 225, 17]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 1, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 255, 255, 255, 254, 17, 225, 163, 0]);
