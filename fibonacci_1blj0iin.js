/**
 * Generates the Fibonacci sequence up to n terms
 * @param {number} n - The number of terms in the Fibonacci sequence to generate
 * @returns {number[]} - Array containing the Fibonacci sequence
 */
function fibonacciSequence(n) {
    if (n <= 0) {
        return [];
    } else if (n === 1) {
        return [0];
    } else if (n === 2) {
        return [0, 1];
    }
    
    const sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        const nextTerm = sequence[i - 1] + sequence[i - 2];
        sequence.push(nextTerm);
    }
    
    return sequence;
}

/**
 * Outputs the Fibonacci sequence up to n terms to the console
 * @param {number} n - The number of terms in the Fibonacci sequence to output
 */
function printFibonacci(n) {
    const sequence = fibonacciSequence(n);
    console.log(`Fibonacci sequence up to ${n} terms:`, sequence.join(', '));
    return sequence;
}

// Example usage:
// printFibonacci(10);