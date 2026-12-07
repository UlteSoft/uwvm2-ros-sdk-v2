<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/robotis/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 4, 0) !== [3]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 4, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 11, 0) !== [151, 255, 255, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 11, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 12, 0) !== [44, 1, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 12, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 13, 0) !== [0, 0, 68, 65]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 13, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
