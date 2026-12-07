<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/nvidia-groot/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 0, 1) !== [0, 0, 0, 62]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 1, 0) !== [0, 0, 64, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 1, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 2, 1) !== [0, 0, 128, 190]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 2, 1) !== null) exit(1);
}
check(Observation::SAMPLE);
