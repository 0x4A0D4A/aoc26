#!/usr/bin/env -S perl -l

$hash{$_}++ while <>;
@ids_by_freq = (sort {$hash{$b} <=> $hash{$a}} keys %hash);
$answer = $ids_by_freq[0] * $ids_by_freq[1] * $ids_by_freq[2];

print $answer;
