require_relative "../lib/caesar.rb"

describe "Caesar cipher" do
  describe "#caesar_shift" do
    context "when given small shift" do
      it "returns shifted character" do
        shift = 5
        character = "a"
        expect(caesar_shift(character, shift)).to eq("f")
      end
    end

    context "when given small negative shift" do
      it "returns shifted character" do
        shift = -5
        character = "f"
        expect(caesar_shift(character, shift)).to eq("a")
      end
    end

    context "when given big shift" do
      it "returns shifted character" do
        shift = 26
        character = "s"
        expect(caesar_shift(character, shift)).to eq("s")
      end
    end

    context "when given big negative shift" do
      it "returns shifted character" do
        shift = -53
        character = "a"
        expect(caesar_shift(character, shift)).to eq("z")
      end
    end
  end

  describe "#caesar_cipher" do
    context "when given a single word" do
      it "returns a ciphered word" do
        word = "Hello"
        shift = 1
        expect(caesar_cipher(word, shift)).to eq("Ifmmp")
      end
    end

    context "when given a phrase" do
      it "returns ciphered phrase" do
        phrase = "Hello world"
        shift = 1
        expect(caesar_cipher(phrase, shift)).to eq("Ifmmp xpsme")
      end
    end

    context "when message contains symbols" do
      it "return ciphered message with symbols remaining untouched" do
        phrase = "Hello, world!"
        shift = 1
        expect(caesar_cipher(phrase, shift)).to eq("Ifmmp, xpsme!")
      end
    end
  end
end
