// Rust Ownership Concept Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    {
        let s1 = String::from("hello");
        println!("s1: {}", s1);
        
        let s2 = s1; // s1's ownership is moved to s2
        // println!("s1: {}", s1); // This would cause a compile error!
        println!("s2: {}", s2);
        println!("s1 was moved to s2, so s1 is no longer valid");
    }

    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    {
        let s3 = String::from("world");
        println!("Before function call, s3: {}", s3);
        
        take_ownership(s3); // s3's ownership is moved to the function
        // println!("s3: {}", s3); // This would cause a compile error!
        
        let x = 5;
        println!("Before function call, x: {}", x);
        make_copy(x); // x is copied (not moved) because it's an integer (Copy type)
        println!("After function call, x: {}", x); // This works fine
    }

    // Example 3: Returning values and scope
    println!("\n=== Example 3: Returning Values and Scope ===");
    {
        let s4 = String::from("hello");
        println!("Before function: s4 = {}", s4);
        
        let s5 = take_and_return_ownership(s4); // Ownership is moved to function and back
        println!("After function: s5 = {}", s5);
        // s4 is no longer valid here
    }

    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing (References) ===");
    {
        let s6 = String::from("hello");
        let len = calculate_length(&s6); // Borrow s6 without taking ownership
        println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    }

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    {
        let mut s7 = String::from("hello");
        println!("Before mutation: {}", s7);
        change(&mut s7); // Mutable borrow
        println!("After mutation: {}", s7);
    }

    // Example 6: Multiple immutable borrows vs mutable borrow
    println!("\n=== Example 6: Borrowing Rules ===");
    {
        let mut s8 = String::from("hello");
        
        // Multiple immutable references are allowed
        let r1 = &s8;
        let r2 = &s8;
        println!("r1: {}, r2: {}", r1, r2);
        
        // Now we can create a mutable reference (after r1 and r2 go out of scope)
        let r3 = &mut s8;
        println!("r3 (mutable): {}", r3);
    }
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string '{}' is now owned by this function and will be dropped when the function ends", some_string);
} // some_string goes out of scope and is dropped

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("The integer {} is copied, not moved", some_integer);
} // some_integer goes out of scope, but nothing special happens since integers implement Copy

// Function that takes ownership and returns it
fn take_and_return_ownership(some_string: String) -> String {
    println!("Processing string: {}", some_string);
    some_string // Return ownership to the caller
}

// Function that borrows a reference to a String
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that mutably borrows a reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Modify the original string through the mutable reference
}