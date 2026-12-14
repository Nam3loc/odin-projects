require_relative "caesar_cipher"

RSpec.describe "caesar_cipher" do
  it "matches the example on the Odin page" do
    expect(caesar_cipher("What a string!", 5)).to eq("Bmfy f xywnsl!")
  end

  it "shifts right" do
    expect(caesar_cipher("abc", 1)).to eq("bcd")
  end

  it "wraps from z to a" do
    expect(caesar_cipher("xyz", 3)).to eq("abc")
  end

  it "keeps the same case" do
    expect(caesar_cipher("AbC", 1)).to eq("BcD")
  end

  it "leaves spaces, digits and punctuation alone" do
    expect(caesar_cipher("a b, 1!", 1)).to eq("b c, 1!")
  end

  it "handles an empty string" do
    expect(caesar_cipher("", 3)).to eq("")
  end

  it "handles a shift of 0" do
    expect(caesar_cipher("abc", 0)).to eq("abc")
  end

  it "handles a shift bigger than 26" do
    expect(caesar_cipher("abc", 30)).to eq("efg")
    expect(caesar_cipher("abc", 52)).to eq("abc")
  end

  it "handles a negative shift" do
    expect(caesar_cipher("abc", -1)).to eq("zab")
  end
end
