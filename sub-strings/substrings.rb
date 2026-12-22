# Sub Strings (The Odin Project)
# https://www.theodinproject.com/lessons/ruby-sub-strings

def substrings(string, dictionary)
  results = {}
  downcase_string = string.downcase
  downcase_dictionary = dictionary.map(&:downcase)

  downcase_dictionary.each do |word|
    matches = downcase_string.scan(word)
    if matches.any?
      results[word] = matches.count
    end
  end
  results
end