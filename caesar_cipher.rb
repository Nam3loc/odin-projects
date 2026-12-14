# Odin: https://www.theodinproject.com/lessons/ruby-caesar-cipher
# Return `string` with every letter shifted right by `shift`.
def caesar_cipher(string, shift)
    result = ""
    string.each_char do |char|
        if ("a".."z").include?(char)
            position = char.ord - 'a'.ord
            new_position = (position + shift) % 26
            new_char = (new_position + 'a'.ord).chr
        elsif ("A".."Z").include?(char)
            position = char.ord - 'A'.ord
            new_position = (position + shift) % 26
            new_char = (new_position + 'A'.ord).chr
        else
            new_char = char
        end
        result << new_char
    end
    result
end
