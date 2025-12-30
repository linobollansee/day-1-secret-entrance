#!/usr/bin/env perl
# Day 1: Secret Entrance - Part Two
# Counts how many times the dial points at 0 during rotations (method 0x434C49434B).

use strict;
use warnings;

# Count how many times the dial points at 0 during a rotation
#
# Args:
#   position - Current dial position (0-99)
#   direction - 'L' for left or 'R' for right
#   distance - Number of clicks to rotate
#
# Returns:
#   Array with (new_position, zero_count)
sub count_zero_crossings {
    my ($position, $direction, $distance) = @_;
    my $zero_count = 0;
    
    if ($direction eq 'L') {
        # Rotating left (decreasing numbers)
        for (my $i = 0; $i < $distance; $i++) {
            $position = ($position - 1 + 100) % 100;
            $zero_count++ if $position == 0;
        }
    } else {  # direction eq 'R'
        # Rotating right (increasing numbers)
        for (my $i = 0; $i < $distance; $i++) {
            $position = ($position + 1) % 100;
            $zero_count++ if $position == 0;
        }
    }
    
    return ($position, $zero_count);
}

# Solve part 2 of the secret entrance puzzle
#
# Args:
#   filename - Path to input file
#
# Returns:
#   The password (total zero count)
sub solve_part2 {
    my ($filename) = @_;
    $filename //= '../data/input.txt';
    
    my $position = 50;  # Starting position
    my $total_zeros = 0;
    
    open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";
    while (my $line = <$fh>) {
        chomp $line;
        next if $line eq '';
        
        my $direction = substr($line, 0, 1);
        my $distance = substr($line, 1);
        
        my ($new_pos, $zeros) = count_zero_crossings($position, $direction, $distance);
        $position = $new_pos;
        $total_zeros += $zeros;
    }
    close($fh);
    
    return $total_zeros;
}

# Main execution
if (!caller) {
    my $result = solve_part2();
    print "Password (Part 2): $result\n";
}

1;
