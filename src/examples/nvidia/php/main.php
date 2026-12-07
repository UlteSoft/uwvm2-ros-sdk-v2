<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/nvidia/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 3, 0) !== [120, 86, 52, 18]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 3, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 4, 0) !== [177, 203, 116, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 4, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 5, 0) !== [5, 0, 0, 0, 1, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 5, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 18, 52, 86, 120, 0, 116, 203, 177, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 5]);
