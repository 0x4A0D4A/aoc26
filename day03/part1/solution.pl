#!/usr/bin/env -S perl

chomp, push(@map, [ split // ]) while <>;

for ($y = 0; $y < @map; $y++) {
    for ($x = 0; $x < @{$map[$y]}; $x++) {
        if ($map[$y][$x] eq '#') {
            for ($i = 1; $i < @{$map[$y]}-$x && $i < @map-$y; $i++) {
                if ($map[$y][$x+$i] eq '#' && $map[$y+$i][$x] eq '#' && $map[$y+$i][$x+$i] eq '#') {
                    $squares++;
                }
            }
        }
    }
}

print $squares;
