import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;

/**
 * Day 1: Secret Entrance - Part Two
 * Counts how many times the dial points at 0 during rotations (method 0x434C49434B).
 */
public class solution_part2 {
    
    /**
     * Result class to hold position and zero count
     */
    static class RotationResult {
        int position;
        int zeroCount;
        
        RotationResult(int position, int zeroCount) {
            this.position = position;
            this.zeroCount = zeroCount;
        }
    }
    
    /**
     * Count how many times the dial points at 0 during a rotation.
     * 
     * @param position Current dial position (0-99)
     * @param direction 'L' for left or 'R' for right
     * @param distance Number of clicks to rotate
     * @return RotationResult with new position and zero count
     */
    static RotationResult countZeroCrossings(int position, char direction, int distance) {
        int zeroCount = 0;
        
        if (direction == 'L') {
            // Rotating left (decreasing numbers)
            for (int i = 0; i < distance; i++) {
                position = (position - 1 + 100) % 100;
                if (position == 0) {
                    zeroCount++;
                }
            }
        } else { // direction == 'R'
            // Rotating right (increasing numbers)
            for (int i = 0; i < distance; i++) {
                position = (position + 1) % 100;
                if (position == 0) {
                    zeroCount++;
                }
            }
        }
        
        return new RotationResult(position, zeroCount);
    }
    
    /**
     * Solve part 2 of the secret entrance puzzle.
     * 
     * @param filename Path to input file
     * @return The password (total zero count)
     * @throws IOException if file cannot be read
     */
    static int solvePart2(String filename) throws IOException {
        int position = 50; // Starting position
        int totalZeros = 0;
        
        try (BufferedReader reader = new BufferedReader(new FileReader(filename))) {
            String line;
            while ((line = reader.readLine()) != null) {
                line = line.trim();
                if (line.isEmpty()) {
                    continue;
                }
                
                char direction = line.charAt(0);
                int distance = Integer.parseInt(line.substring(1));
                
                RotationResult result = countZeroCrossings(position, direction, distance);
                position = result.position;
                totalZeros += result.zeroCount;
            }
        }
        
        return totalZeros;
    }
    
    public static void main(String[] args) {
        try {
            int result = solvePart2("../data/input.txt");
            System.out.println("Password (Part 2): " + result);
        } catch (IOException e) {
            System.err.println("Error: " + e.getMessage());
            System.exit(1);
        }
    }
}
