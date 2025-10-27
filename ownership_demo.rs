// Rust Ownership Demo
// This program demonstrates the core ownership concepts in Rust
//
// To run this code:
// 1. Install Rust: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
// 2. Compile: rustc ownership_demo.rs
// 3. Run: ./ownership_demo
//
// Expected output would be:
// s1: hello
// s2: hello
// s2: hello, s3: hello
// Received ownership of: world
// The length of 'borrowed' is 8.
// Before mutation: hello
// After mutation: hello, world!
// r1: rules, r2: rules
// r3: rules

fn main() {
    // 1. Ownership: Each value has a single owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. Move semantics: When we assign s1 to s2, ownership moves
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 3. Cloning: To create a new owner, we must clone
    let s3 = s2.clone();
    println!("s2: {}, s3: {}", s2, s3);

    // 4. Function ownership transfer
    let s4 = String::from("world");
    takes_ownership(s4); // s4 is moved into the function
    // println!("s4: {}", s4); // This would cause a compile error!

    // 5. Function borrowing
    let s5 = String::from("borrowed");
    let len = calculate_length(&s5); // &s5 creates a reference
    println!("The length of '{}' is {}.", s5, len);

    // 6. Mutable borrowing
    let mut s6 = String::from("hello");
    println!("Before mutation: {}", s6);
    change_string(&mut s6); // &mut s6 creates a mutable reference
    println!("After mutation: {}", s6);

    // 7. Borrowing rules demonstration
    let s7 = String::from("rules");
    let r1 = &s7; // immutable reference
    let r2 = &s7; // another immutable reference
    println!("r1: {}, r2: {}", r1, r2);

    let r3 = &mut s7; // mutable reference - this would cause error if r1 and r2 were still in scope
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that borrows a reference to a String
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so no ownership is transferred
} // s goes out of scope, but since it doesn't own the data, nothing happens

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", world!"); // We can modify the string through the mutable reference
}