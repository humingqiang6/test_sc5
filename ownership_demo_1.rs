// Rust Ownership Demonstration
// This code shows the core concepts of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2);
    
    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    
    // s3 is no longer valid here
    // println!("{}", s3); // This would cause an error
    
    let x = 5; // i32 is Copy type, so it behaves differently
    makes_copy(x); // x is copied, not moved
    println!("x is still valid after makes_copy: {}", x); // This works fine
    
    // Example 3: Functions that return values
    println!("\n=== Example 3: Functions that Return Values ===");
    let s4 = gives_ownership(); // gives_ownership moves its return value to s4
    println!("s4 received ownership: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 receives return value
    println!("s6 received ownership: {}", s6);
    
    // Example 4: Borrowing to avoid taking ownership
    println!("\n=== Example 4: Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After change: {}", s8);
    
    // Example 6: Multiple immutable references or one mutable reference
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Mutable reference - we can't have immutable references at the same time
    let r3 = &mut s9;
    println!("r3: {}", r3);
    
    // Example 7: Dangling references prevention
    println!("\n=== Example 7: Dangling References Prevention ===");
    let s10 = no_dangle(); // This works fine
    println!("Successfully got string without dangling reference: {}", s10);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (i32)
fn makes_copy(some_integer: i32) {
    println!("Received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Move some_string to the calling function
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return the ownership to the calling function
}

// Function that borrows a reference instead of taking ownership
fn calculate_length(s: &String) -> usize {
    s.len() // We can use s here but don't own it
} // s goes out of scope but since we don't own it, nothing happens

// Function that mutably borrows a string
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// Function that returns a string to avoid dangling reference
fn no_dangle() -> String {
    let s = String::from("hello");
    s // Return the ownership to prevent dangling reference
}