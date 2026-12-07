<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/agibot/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 1, 0) !== [0, 0, 0, 0, 0, 0, 224, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 1, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 2, 0) !== [0, 0, 0, 0, 0, 0, 208, 191]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 3, 0) !== [0, 0, 0, 0, 0, 0, 252, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 3, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 4, 0) !== [1, 1]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 4, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 63, 224, 0, 0, 0, 0, 0, 0, 191, 208, 0, 0, 0, 0, 0, 0, 63, 252, 0, 0, 0, 0, 0, 0, 1, 1]);
