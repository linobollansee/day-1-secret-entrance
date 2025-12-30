#!/usr/bin/env php
<?php
/**
 * Day 1: Secret Entrance - Part Two
 * Counts how many times the dial points at 0 during rotations (method 0x434C49434B).
 */

/**
 * Count how many times the dial points at 0 during a rotation.
 * 
 * @param int $position Current dial position (0-99)
 * @param string $direction 'L' for left or 'R' for right
 * @param int $distance Number of clicks to rotate
 * @return array Array with ['position' => new_position, 'zero_count' => zero_count]
 */
function countZeroCrossings($position, $direction, $distance) {
    $zeroCount = 0;
    
    if ($direction === 'L') {
        // Rotating left (decreasing numbers)
        for ($i = 0; $i < $distance; $i++) {
            $position = ($position - 1 + 100) % 100;
            if ($position === 0) {
                $zeroCount++;
            }
        }
    } else { // $direction === 'R'
        // Rotating right (increasing numbers)
        for ($i = 0; $i < $distance; $i++) {
            $position = ($position + 1) % 100;
            if ($position === 0) {
                $zeroCount++;
            }
        }
    }
    
    return ['position' => $position, 'zero_count' => $zeroCount];
}

/**
 * Solve part 2 of the secret entrance puzzle.
 * 
 * @param string $filename Path to input file
 * @return int The password (total zero count)
 */
function solvePart2($filename = '../data/input.txt') {
    $position = 50; // Starting position
    $totalZeros = 0;
    
    $lines = file($filename, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    foreach ($lines as $line) {
        $line = trim($line);
        if (empty($line)) {
            continue;
        }
        
        $direction = $line[0];
        $distance = (int)substr($line, 1);
        
        $result = countZeroCrossings($position, $direction, $distance);
        $position = $result['position'];
        $totalZeros += $result['zero_count'];
    }
    
    return $totalZeros;
}

// Main execution
if (php_sapi_name() === 'cli' && basename(__FILE__) === basename($_SERVER['PHP_SELF'])) {
    $result = solvePart2();
    echo "Password (Part 2): $result\n";
}
