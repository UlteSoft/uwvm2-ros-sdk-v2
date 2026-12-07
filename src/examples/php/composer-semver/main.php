<?php
declare(strict_types=1);

use Composer\Semver\Semver;

spl_autoload_register(static function (string $class): void {
    $prefix = 'Composer\\Semver\\';
    if (str_starts_with($class, $prefix)) {
        $file = str_replace('\\', '/', substr($class, strlen($prefix)));
        require __DIR__ . '/vendor/composer/semver/src/' . $file . '.php';
    }
});

// Resolve each consumer's constraint against the published driver versions.
$released = ['1.0.0', '1.2.3', '1.8.4', '2.0.0', '2.3.1', '2.4.0', '3.0.0'];
$constraints = ['controller' => '^1.2', 'gateway' => '~2.3.0', 'recorder' => '1.* || ^3.0'];
foreach ($constraints as $consumer => $constraint) {
    $matches = Semver::rsort(Semver::satisfiedBy($released, $constraint));
    if (!$matches) {
        throw new RuntimeException("No released driver satisfies $consumer ($constraint)");
    }
    echo $consumer, ' ', $matches[0], PHP_EOL;
}
