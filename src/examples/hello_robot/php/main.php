<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/hello_robot/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 0, 0) !== [0, 0, 0, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 2, 0) !== [0, 0, 24, 65]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 3, 0) !== [136, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 3, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 8, 0) !== [1, 2, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 8, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 10, 0) !== [120, 86, 52, 18]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 10, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
