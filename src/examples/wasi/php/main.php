<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/wasi/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 0, 0) !== [4]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 2, 0) !== [1, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 4, 0) !== [66, 0, 0, 0, 0, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 4, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 5, 0) !== [1, 0, 0, 0, 1, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 5, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
