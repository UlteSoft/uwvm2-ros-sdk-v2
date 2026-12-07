<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/agilex/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 0, 0) !== [0, 0, 0, 0, 0, 96, 82, 64]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 2, 0) !== [0, 0, 0, 0, 0, 32, 72, 64]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 3, 0) !== [0, 0, 0, 0, 0, 0, 248, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 3, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 5, 0) !== [2]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 5, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
