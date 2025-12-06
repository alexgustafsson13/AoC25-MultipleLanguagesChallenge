use std::fs::File;
use std::io::{BufRead, BufReader};

fn main() {
    let file = File::open("Puzzle6_Rust/input.txt").expect("Cannot open input.txt");
    let reader = BufReader::new(file);

    for line in reader.lines() {
        let text = line.unwrap();
        // Process text here
        println!("{}", text);
    }
}
