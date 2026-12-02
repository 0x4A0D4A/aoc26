#!/usr/bin/env -S perl

%mapping = ('r' => 0, 'o' => 1, 'y' => 2, 'b' => 3, 'g' => 4, 'v' => 5,);
chomp($instructions = <>);

foreach $instruction (split('', $instructions)) {
    $distance_travelled += ($mapping{$instruction} - $current_pos) % 6 || 6;
    $current_pos = $mapping{$instruction};
}

print $distance_travelled;
