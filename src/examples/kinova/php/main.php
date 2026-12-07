<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/kinova/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 0, 0) !== [210, 4, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 2, 0) !== [150, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 7, 0) !== [0, 0, 62, 66]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 7, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 8, 0) !== [0, 0, 41, 66]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 8, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
