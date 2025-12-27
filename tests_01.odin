// Returns the longest palindromic substring of s
longest_palindrome_substring :: proc(s: string) -> string {
    n := len(s)
    if n <= 1 {
        return s
    }

    // dp[i][j] == true if s[i..j] is a palindrome
    // We'll store it as a flat dynamic array and index by i*n + j
    dp_len := n * n
    dp := make([dynamic]bool, dp_len, context.temp_allocator)

    // Track best answer
    best_start := 0
    best_len := 1 // any single char is a palindrome

    // Base case: length 1 substrings
    for i in 0 ..< n {
        dp[i*n + i] = true
    }

    // Base case: length 2 substrings
    for i in 0 ..< n-1 {
        if s[i] == s[i+1] {
            dp[i*n + (i+1)] = true
            best_start = i
            best_len = 2
        }
    }

    // Fill for length >= 3
    for L in 3 ..< n+1 {
        // i is start index; j is end index = i + L - 1
        for i in 0 ..< n-L+1 {
            j := i + L - 1

            // s[i] must equal s[j], and the inner substring must be a palindrome
            if s[i] == s[j] && dp[(i+1)*n + (j-1)] {
                dp[i*n + j] = true

                if L > best_len {
                    best_start = i
                    best_len = L
                }
            }
        }
    }

    return s[best_start:best_start+best_len]
}
