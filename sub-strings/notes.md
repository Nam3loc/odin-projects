# Sub Strings

- **Date:** 2026-12-22
- **Pattern:** frequency counting into a hash (like Valid Anagram)
- **Solved on my own?** With hints, one step at a time. I wrote the code (VS Code autofill helped).

## My first idea

Loop through each letter of the string and of each word, and collect the matches. That found
letters, not words: "owl" has all its letters in "below" but isn't inside it.

## What I learned

- `include?` answers "is it there?"; `scan` returns every match, so `.count` answers "how many?".
- `downcase` and `map` return copies, so keep the result. The `!` versions change the caller's data.
- An empty array is truthy in Ruby, so check `matches.any?`.
- In `irb`, run lines one at a time: a pasted block only shows the last result.
- Big-O: one pass over the dictionary is O(d), not O(1). Each turn scans the string: O(d × n).

## Still to try

`scan` doesn't count overlapping matches: what does `"aaa".scan("aa")` give?
