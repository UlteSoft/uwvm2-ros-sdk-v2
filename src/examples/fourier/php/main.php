<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/fourier/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 2, 0, 0) !== [6, 0, 0, 0, 1, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 2, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 2, 2, 1) !== [0, 0, 0, 0, 0, 0, 192, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 2, 2, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 2, 3, 1) !== [0, 0, 0, 0, 0, 0, 224, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 2, 3, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 2, 7, 0) !== [0, 0, 0, 0, 0, 0, 208, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 2, 7, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 2, 8, 0) !== [0, 0, 0, 0, 0, 0, 232, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 2, 8, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
