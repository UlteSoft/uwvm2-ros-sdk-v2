<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/ros/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 3, 0, 0) !== [0, 0, 0, 0, 0, 0, 224, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 3, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 3, 1, 0) !== [0, 0, 0, 0, 0, 0, 224, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 3, 1, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 3, 2, 0) !== [0, 0, 0, 0, 0, 0, 224, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 3, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 3, 3, 0) !== [0, 0, 0, 0, 0, 0, 224, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 3, 3, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0]);
