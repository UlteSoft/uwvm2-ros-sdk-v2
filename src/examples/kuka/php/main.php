<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/kuka/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 1, 0) !== [2]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 1, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 2, 0) !== [1]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 4, 0) !== [0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 4, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 7, 0) !== [3]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 7, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 3, 0]);
