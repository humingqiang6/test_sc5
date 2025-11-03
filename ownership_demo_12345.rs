// Rust Ownership Demonstration
// This code demonstrates the three key rules of Rust ownership:

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1: {}", s1); // This would cause a compile-time error!
    println!("s2: {}", s2);

    // Demonstrating ownership with functions
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("s3: {}", s3); // This would cause a compile-time error!

    // Demonstrating ownership with integers (Copy types)
    let x = 5;
    makes_copy(x); // x is copied, not moved (integers are Copy types)
    println!("x is still valid after function call: {}", x); // This works!

    // Demonstrating borrowing
    let s4 = String::from("hello");
    let len = calculate_length(&s4); // Borrowing s4 without taking ownership
    println!("The length of '{}' is {}.", s4, len); // s4 is still valid here

    // Demonstrating mutable borrowing
    let mut s5 = String::from("hello");
    change(&mut s5); // Mutable borrow
    println!("After mutation: {}", s5);

    // Demonstrating string slices
    let my_string = String::from("hello world");
    let word = first_word(&my_string);
    println!("First word: {}", word);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here, and `drop` is called
    // The memory is freed
}

// Function that works with a copy (for Copy types like integers)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since it's a Copy type,
    // nothing special happens
}

// Function that borrows a reference to a String
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference to a String, so it doesn't take ownership
    // The String is not dropped when this function ends
}

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // Can modify because it's mutable
}

// Function that returns a string slice
fn first_word(s: &String) -> &str {
    let bytes = s.as_bytes();

    for (i, &item) in bytes.iter().enumerate() {
        if item == b' ' {
            return &s[0..i];
        }
    }

    &s[..] // Return the entire string if no space is found
}