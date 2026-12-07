<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/deep_robotics/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 0) !== [0, 0, 128, 62]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 2, 0) !== [0, 0, 64, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 5, 0) !== [0, 0, 192, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 5, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 8, 0) !== [0, 0, 24, 65]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 8, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 191, 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 24, 0, 0]);
