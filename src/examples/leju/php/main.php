<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/leju/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 0, 1, 0) !== [110, 190, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 1, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 2, 0) !== [204, 247, 255, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 5, 0) !== [65]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 5, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 0, 8, 1) !== [253, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 0, 8, 1) !== null) exit(1);
}
check(Observation::SAMPLE);
