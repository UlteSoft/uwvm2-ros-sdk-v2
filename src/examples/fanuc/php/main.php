<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/fanuc/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 0) !== [0, 0, 32, 192]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 2, 0) !== [0, 0, 4, 65]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 5, 0) !== [0, 0, 0, 190]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 5, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 6, 0) !== [2, 0, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 6, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 192, 32, 0, 0, 0, 0, 0, 0, 65, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 190, 0, 0, 0, 0, 0, 0, 2]);
