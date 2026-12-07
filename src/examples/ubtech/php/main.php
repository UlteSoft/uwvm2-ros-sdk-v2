<?php
declare(strict_types=1);
require_once __DIR__ . '/uwrosv2/platform/ubtech/observation.php';
use UwRosV2\Platform\Observation;
function check(array $d): void {
    if (Observation::projectBytes($d, count($d), 1, 14, 0) !== [0, 0, 64, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 14, 0) !== null) exit(1);
    if (Observation::projectBytes($d, count($d), 1, 8, 0) !== [0, 0, 0, 0, 0, 0, 192, 63]) exit(1);
    if (Observation::projectBytes($d, count($d) - 1, 1, 8, 0) !== null) exit(1);
}
check(Observation::SAMPLE);
check([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 63, 192, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0, 0, 0, 63, 64, 0, 0, 0, 0, 0, 6, 102, 114, 97, 109, 101, 0]);
