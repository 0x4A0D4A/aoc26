#!/usr/bin/env -S perl -l

chomp, $hash{$_}++ while <>;
@ids_by_freq = (sort {$hash{$a} <=> $hash{$b}} keys %hash);
$answer = $ids_by_freq[0] * $ids_by_freq[1] * $ids_by_freq[2];

print $answer;
