<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/franka/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 1) !== [0, 0, 0, 0, 0, 0, 240, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 1, 1) !== [0, 0, 0, 0, 0, 0, 240, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 1, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 2, 1) !== [0, 0, 0, 0, 0, 0, 240, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 2, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 3, 1) !== [0, 0, 0, 0, 0, 0, 176, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 3, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 4, 1) !== [0, 0, 0, 0, 0, 0, 208, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 4, 1) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 63, 242, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 191, 232, 0, 0, 0, 0, 0, 0, 63, 240, 0, 0, 0, 0, 0, 0, 63, 208, 0, 0, 0, 0, 0, 0, 191, 240, 0, 0, 0, 0, 0, 0, 63, 160, 0, 0, 0, 0, 0, 0, 191, 176, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0]);
