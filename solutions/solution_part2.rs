use std::fs;
use std::io::{self, BufRead};

/// Count how many times the dial points at 0 during a rotation
fn count_zero_crossings(mut position: i32, direction: char, distance: i32) -> (i32, i32) {
    let mut zero_count = 0;

    if direction == 'L' {
        // Rotating left (decreasing numbers)
        for _ in 0..distance {
            position = (position - 1 + 100) % 100;
            if position == 0 {
                zero_count += 1;
            }
        }
    } else {
        // Rotating right (increasing numbers)
        for _ in 0..distance {
            position = (position + 1) % 100;
            if position == 0 {
                zero_count += 1;
            }
        }
    }

    (position, zero_count)
}

/// Solve part 2 of the secret entrance puzzle
fn solve_part2(filename: &str) -> io::Result<i32> {
    let file = fs::File::open(filename)?;
    let reader = io::BufReader::new(file);

    let mut position = 50; // Starting position
    let mut total_zeros = 0;

    for line in reader.lines() {
        let line = line?;
        if line.is_empty() {
            continue;
        }

        let direction = line.chars().next().unwrap();
        let distance: i32 = line[1..].parse().unwrap();

        let (new_position, zeros) = count_zero_crossings(position, direction, distance);
        position = new_position;
        total_zeros += zeros;
    }

    Ok(total_zeros)
}

fn main() {
    match solve_part2("../data/input.txt") {
        Ok(result) => println!("Password (Part 2): {}", result),
        Err(e) => eprintln!("Error: {}", e),
    }
}
