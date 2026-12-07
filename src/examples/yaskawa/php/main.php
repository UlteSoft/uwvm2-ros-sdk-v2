<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/yaskawa/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 0, 0) !== [3, 4, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 0, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 2, 0) !== [254, 255, 255, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 2, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 3, 0) !== [255, 255, 255, 255]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 3, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 4, 0) !== [232, 3, 0, 0]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 4, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 0, 4, 3, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 255, 255, 255, 254, 255, 255, 255, 255, 0, 0, 3, 232]);
