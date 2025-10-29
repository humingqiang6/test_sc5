// Rust Ownership Demo
// This program demonstrates the core ownership concepts in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Ownership basics
    println!("1. Ownership basics:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Moving ownership - s1 is no longer valid after this
    let s2 = s1;  // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 is no longer accessible after move\n");

    // 2. Function ownership transfer
    println!("2. Function ownership transfer:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3);  // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5;  // Integer (Copy type)
    println!("Before function call - x = {}", x);
    make_copy(x);  // x is copied, not moved
    println!("After function call - x = {} (still accessible)\n", x);

    // 3. Return values and scope
    println!("3. Return values and scope:");
    let s4 = gives_ownership();  // Function returns ownership
    println!("After gives_ownership() - s4 = {}", s4);
    
    let s5 = String::from("rust");
    println!("Before takes_and_gives_back() - s5 = {}", s5);
    let s6 = takes_and_gives_back(s5);  // Transfers ownership and returns it
    println!("After takes_and_gives_back() - s6 = {}", s6);
    // s5 is no longer valid here
    println!("s5 is no longer accessible after transfer\n");

    // 4. References and borrowing
    println!("4. References and borrowing:");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // Borrow s7 without taking ownership
    println!("The length of '{}' is {}.\n", s7, len);  // s7 is still valid

    // 5. Mutable references
    println!("5. Mutable references:");
    let mut s8 = String::from("hi");
    println!("Before mutation - s8 = {}", s8);
    change(&mut s8);  // Mutable borrow
    println!("After mutation - s8 = {}", s8);
    println!();
    
    // 6. Demonstrating borrowing rules
    println!("6. Borrowing rules - cannot have multiple mutable references:");
    let mut s9 = String::from("hello");
    {
        let r1 = &mut s9;
        println!("r1 = {}", r1);
    } // r1 goes out of scope here, so we can make a new reference
    
    let r2 = &mut s9;
    println!("r2 = {}", r2);
    println!();
    
    // Immutable and mutable references
    println!("7. Immutable and mutable references:");
    let s10 = String::from("hello");
    let r3 = &s10; // immutable reference
    let r4 = &s10; // immutable reference
    println!("r3 = {}, r4 = {} (multiple immutable refs allowed)", r3, r4);
    
    // let r5 = &mut s10; // This would cause a compile error!
    // println!("r5 = {}", r5);
    
    let r5 = &mut s10.clone(); // Clone to avoid conflict
    println!("r5 = {} (on a clone to avoid conflict)", r5);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (integers implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received a copy of: {}", some_integer);
    // some_integer goes out of scope, but since it's Copy, nothing special happens
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string  // Return ownership to the caller
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // Return ownership to the caller
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length(s: &String) -> usize {
    s.len()  // Return length, s is not dropped since it was borrowed
}

// Function that mutates a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}