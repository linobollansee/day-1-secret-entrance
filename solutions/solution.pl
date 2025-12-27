#!/usr/bin/perl
use strict;
use warnings;

my $position = 50;
my $count = 0;

open(my $fh, '<', '../data/input.txt');

while (my $line = <$fh>) {
    chomp $line;
    my $direction = substr($line, 0, 1);
    my $distance = substr($line, 1);
    
    if ($direction eq 'L') {
        $position = ($position - $distance) % 100;
    } else {
        $position = ($position + $distance) % 100;
    }
    
    $count++ if $position == 0;
}

close($fh);
print "$count\n";
