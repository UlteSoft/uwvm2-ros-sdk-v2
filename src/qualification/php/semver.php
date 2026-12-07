<?php
declare(strict_types=1);

use Composer\Semver\Semver;

/* The qualification mounts or embeds the pinned composer/semver src directory
 * unchanged under vendor/composer/semver. */
spl_autoload_register(static function (string $name): void {
    $prefix = 'Composer\\Semver\\';
    if (str_starts_with($name, $prefix)) {
        $relative = str_replace('\\', '/', substr($name, strlen($prefix)));
        require __DIR__ . '/vendor/composer/semver/src/' . $relative . '.php';
    }
});

$versions = ['v0.9.8', '1.0.0', '1.2.3', '1.8.4', '2.0.0-beta.1', '2.0.0', '2.3.1', '2.4.0', '3.0.0'];
$constraints = ['^1.0', '~2.3.0', '>=1.2 <2.4', '1.* || ^3.0', '!=2.0.0', '1.0 - 2.3'];
for ($sample = 0; $sample < 4; ++$sample) {
    $start = hrtime(true);
    $hash = hash_init('sha256');
    for ($repeat = 0; $repeat < 3; ++$repeat) {
        foreach ($constraints as $constraint) {
            $selected = Semver::satisfiedBy($versions, $constraint);
            hash_update($hash, implode(';', Semver::rsort($selected)) . "\n");
        }
    }
    $elapsed = hrtime(true) - $start;
    printf("composer-semver digest=%s ns=%d\n", hash_final($hash), $elapsed);
}
