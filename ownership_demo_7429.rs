// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 is no longer valid after move\n");

    // 2. Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3);  // This would cause a compile error!
    
    let x = 5;  // Integer types implement Copy trait
    println!("Before function call - x = {}", x);
    make_copy(x);  // x is copied, not moved
    println!("After function call - x is still valid: x = {}", x);
    println!();

    // 3. Functions that return values and transfer ownership
    println!("3. Functions that return values:");
    let s4 = String::from("hello");
    println!("Original s4 = {}", s4);
    
    let s5 = take_and_return(s4);  // Ownership transferred to function, then back
    println!("After function call - s5 = {}", s5);
    println!("s4 is no longer valid\n");

    // 4. Borrowing - using references to avoid taking ownership
    println!("4. Borrowing (using references):");
    let s6 = String::from("rust");
    let len = calculate_length(&s6);  // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid here
    println!("s6 is still valid after borrowing\n");

    // 5. Mutable borrowing
    println!("5. Mutable borrowing:");
    let mut s7 = String::from("hello");
    println!("Before mutation: {}", s7);
    change(&mut s7);  // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!();

    // 6. Demonstrating borrowing rules
    println!("6. Borrowing rules - cannot have multiple mutable references:");
    let mut s8 = String::from("test");
    
    {
        let r1 = &mut s8;  // First mutable borrow
        println!("First mutable borrow: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &mut s8;  // Now we can create a new mutable borrow
    println!("After first borrow ended: {}", r2);
    println!();
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
    // some_integer goes out of scope here, but nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return(some_string: String) -> String {
    println!("Taking ownership and returning: {}", some_string);
    some_string  // Return ownership to the caller
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't get dropped when this function ends
}

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // Modify the original string through the reference
}