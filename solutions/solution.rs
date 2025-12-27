use std::fs;

fn main() {
    let mut position = 50;
    let mut count = 0;
    
    let contents = fs::read_to_string("../data/input.txt").unwrap();
    
    for line in contents.lines() {
        let direction = &line[0..1];
        let distance: i32 = line[1..].parse().unwrap();
        
        if direction == "L" {
            position = (position - distance + 100) % 100;
        } else {
            position = (position + distance) % 100;
        }
        
        if position == 0 {
            count += 1;
        }
    }
    
    println!("{}", count);
}
