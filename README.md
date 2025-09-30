# README

This iOS project was created as a demonstration of a **technical screening test for an iOS Developer position**. The main goal is to replicate the experience of a job interview where candidates were asked to debug and fix different types of problems within a limited time frame.  

### Project Context
During the interview, a series of exercises was presented, focusing on error correction, code optimization, and handling key Swift concepts. This repository reproduces those scenarios so they can be explored and solved as practice.  

### Types of Problems Included
- **Common Swift and UIKit/SwiftUI errors**: initialization issues, optionals, type mismatches, generic constraints, and typical compilation errors.  
- **Concurrency challenges**: exercises involving asynchronous operations, `async/await`, `DispatchQueue` usage, and preventing race conditions.  
- **General issues**: cases related to business logic, architecture patterns, or incorrect use of APIs.  

### Project Structure
The project is divided into different *targets*, each representing a different state of the code:  

- **Original**: contains the base code with errors, exactly as it appeared during the screening test.  
- **Stable**: includes fixed solutions, ensuring the project compiles and runs correctly.
  
This allows easy switching between targets in Xcode to run either the original buggy code or the corrected stable version.  

### How to Explore the Project
1. Open the project in **Xcode**.  
2. In the schema selector, choose the *target* you want to review.  
3. Run the project to observe the behavior of the buggy version or the corrected one.  
4. Review inline comments in the code that describe the original errors and explain the applied fixes.  

This setup simulates the experience of a real screening test and offers a structured way to practice debugging and error resolution in Swift.  
