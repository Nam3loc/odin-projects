# Caesar Cipher

[The Odin Project: Caesar Cipher](https://www.theodinproject.com/lessons/ruby-caesar-cipher)

`caesar_cipher(string, shift)` returns the string with each letter shifted right by `shift`,
wrapping z to a, keeping case, leaving non-letters alone.

## Run

```sh
bundle install        # once
bundle exec rspec     # run the tests
ruby -r ./caesar_cipher -e 'puts caesar_cipher("What a string!", 5)'
```
