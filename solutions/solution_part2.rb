#!/usr/bin/env ruby
# Day 1: Secret Entrance - Part Two
# Counts how many times the dial points at 0 during rotations (method 0x434C49434B).

# Count how many times the dial points at 0 during a rotation
#
# @param position [Integer] Current dial position (0-99)
# @param direction [String] 'L' for left or 'R' for right
# @param distance [Integer] Number of clicks to rotate
# @return [Array<Integer>] Array with [new_position, zero_count]
def count_zero_crossings(position, direction, distance)
  zero_count = 0

  if direction == 'L'
    # Rotating left (decreasing numbers)
    distance.times do
      position = (position - 1) % 100
      zero_count += 1 if position == 0
    end
  else # direction == 'R'
    # Rotating right (increasing numbers)
    distance.times do
      position = (position + 1) % 100
      zero_count += 1 if position == 0
    end
  end

  [position, zero_count]
end

# Solve part 2 of the secret entrance puzzle
#
# @param filename [String] Path to input file
# @return [Integer] The password (total zero count)
def solve_part2(filename = '../data/input.txt')
  position = 50 # Starting position
  total_zeros = 0

  File.readlines(filename).each do |line|
    line = line.strip
    next if line.empty?

    direction = line[0]
    distance = line[1..].to_i

    position, zeros = count_zero_crossings(position, direction, distance)
    total_zeros += zeros
  end

  total_zeros
end

if __FILE__ == $0
  result = solve_part2
  puts "Password (Part 2): #{result}"
end
