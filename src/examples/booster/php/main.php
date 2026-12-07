<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/booster/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 1) !== [0, 0, 128, 62]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 1, 1) !== [0, 0, 192, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 1, 1) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 2, 1) !== [0, 0, 28, 65]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 2, 1) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 0, 62, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 191, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 65, 28, 0, 0, 0, 0, 0, 0]);
