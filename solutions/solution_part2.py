#!/usr/bin/env python3
"""
Day 1: Secret Entrance - Part Two
Counts how many times the dial points at 0 during rotations (method 0x434C49434B).
"""

def count_zero_crossings(position, direction, distance):
    """
    Count how many times the dial points at 0 during a rotation.
    
    Args:
        position: Current dial position (0-99)
        direction: 'L' for left (decrease) or 'R' for right (increase)
        distance: Number of clicks to rotate
    
    Returns:
        Tuple of (new_position, zero_count)
    """
    zero_count = 0
    
    if direction == 'L':
        # Rotating left (decreasing numbers)
        for _ in range(distance):
            position = (position - 1) % 100
            if position == 0:
                zero_count += 1
    else:  # direction == 'R'
        # Rotating right (increasing numbers)
        for _ in range(distance):
            position = (position + 1) % 100
            if position == 0:
                zero_count += 1
    
    return position, zero_count


def solve_part2(filename='../data/input.txt'):
    """Solve part 2 of the secret entrance puzzle."""
    position = 50  # Starting position
    total_zeros = 0
    
    with open(filename, 'r') as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            
            direction = line[0]
            distance = int(line[1:])
            
            position, zeros = count_zero_crossings(position, direction, distance)
            total_zeros += zeros
    
    return total_zeros


if __name__ == '__main__':
    result = solve_part2()
    print(f"Password (Part 2): {result}")
