#!/usr/bin/env -S perl

%mapping  = ('r' => 0, 'o' => 1, 'y' => 2, 'b' => 3, 'g' => 4, 'v' => 5);
%ordering = ('r' => 0, 'v' => 1, 'g' => 2, 'b' => 3, 'y' => 4, 'o' => 5);

chomp($input = <>);
@instructions = sort({$ordering{$a} <=> $ordering{$b}} (split('', $input)));

foreach $instruction (@instructions) {
    $distance_travelled += ($mapping{$instruction} - $current_pos) % 6 || 6;
    $current_pos = $mapping{$instruction};
}

print $distance_travelled;
