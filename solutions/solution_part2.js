#!/usr/bin/env node
/**
 * Day 1: Secret Entrance - Part Two
 * Counts how many times the dial points at 0 during rotations (method 0x434C49434B).
 */

const fs = require("fs");

/**
 * Count how many times the dial points at 0 during a rotation.
 * @param {number} position - Current dial position (0-99)
 * @param {string} direction - 'L' for left or 'R' for right
 * @param {number} distance - Number of clicks to rotate
 * @returns {Object} Object with newPosition and zeroCount
 */
function countZeroCrossings(position, direction, distance) {
  let zeroCount = 0;

  if (direction === "L") {
    // Rotating left (decreasing numbers)
    for (let i = 0; i < distance; i++) {
      position = (position - 1 + 100) % 100;
      if (position === 0) {
        zeroCount++;
      }
    }
  } else {
    // direction === 'R'
    // Rotating right (increasing numbers)
    for (let i = 0; i < distance; i++) {
      position = (position + 1) % 100;
      if (position === 0) {
        zeroCount++;
      }
    }
  }

  return { newPosition: position, zeroCount: zeroCount };
}

/**
 * Solve part 2 of the secret entrance puzzle.
 * @param {string} filename - Path to input file
 * @returns {number} The password (total zero count)
 */
function solvePart2(filename = "../data/input.txt") {
  const input = fs.readFileSync(filename, "utf-8");
  const lines = input.trim().split("\n");

  let position = 50; // Starting position
  let totalZeros = 0;

  for (const line of lines) {
    if (!line.trim()) continue;

    const direction = line[0];
    const distance = parseInt(line.substring(1));

    const result = countZeroCrossings(position, direction, distance);
    position = result.newPosition;
    totalZeros += result.zeroCount;
  }

  return totalZeros;
}

if (require.main === module) {
  const result = solvePart2();
  console.log(`Password (Part 2): ${result}`);
}

module.exports = { solvePart2, countZeroCrossings };
