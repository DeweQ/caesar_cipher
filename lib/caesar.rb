def caesar_shift(character, shift)
  return character unless character.ord.between?(65, 90) || character.ord.between?(97, 122)

  base = character.ord < 91 ? 65 : 97
  shifted = (((character.ord - base) + shift) % 26) + base
  shifted.chr
end

def caesar_cipher(message, shift)
  result = ""
  message.chars.each { |character| result << caesar_shift(character, shift) }
  result
end
