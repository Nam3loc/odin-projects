require_relative "substrings"

RSpec.describe "substrings" do
  let(:dictionary) do
    ["below", "down", "go", "going", "horn", "how", "howdy", "it", "i", "low", "own", "part", "partner", "sit"]
  end

  it "finds the substrings of one word" do
    expect(substrings("below", dictionary)).to eq({ "below" => 1, "low" => 1 })
  end

  it "counts substrings across a sentence, ignoring case" do
    expect(substrings("Howdy partner, sit down! How's it going?", dictionary)).to eq(
      { "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1, "it" => 2,
        "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 }
    )
  end
end
