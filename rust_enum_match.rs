use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Define an enum to demonstrate match usage
#[derive(Debug)]
enum Color {
    Red,
    Green,
    Blue,
    Custom(u8, u8, u8), // RGB values
}

// Function that uses match to handle different enum values
fn describe_color(color: Color) -> String {
    match color {
        Color::Red => "This is red color".to_string(),
        Color::Green => "This is green color".to_string(),
        Color::Blue => "This is blue color".to_string(),
        Color::Custom(r, g, b) => format!("Custom color with RGB({}, {}, {})", r, g, b),
    }
}

// Generate a random filename based on current timestamp
fn generate_random_filename() -> String {
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    format!("/workspace/color_output_{}.txt", now.as_secs())
}

fn main() {
    // Create different enum values to test
    let colors = vec![
        Color::Red,
        Color::Green,
        Color::Blue,
        Color::Custom(255, 165, 0), // Orange
        Color::Custom(128, 0, 128), // Purple
    ];

    // Process each color with match and collect results
    let mut output = String::new();
    output.push_str("Color descriptions using match:\n");
    output.push_str("===============================\n");
    
    for color in colors {
        let description = describe_color(color);
        output.push_str(&format!("{} -> {}\n", format!("{:?}", color), description));
    }

    // Generate a random filename and write to it
    let filename = generate_random_filename();
    let mut file = File::create(&filename).expect("Unable to create file");
    file.write_all(output.as_bytes()).expect("Unable to write to file");
    
    println!("Output written to file: {}", filename);
    println!("{}", output);
}