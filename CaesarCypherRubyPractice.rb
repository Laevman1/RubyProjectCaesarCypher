
#caesar cypher

def caesar_cypher (input, shift)
  output = ""
  alphabet = "abcdefghijklmnopqrstuvwxyz"
  alphabet_upper = alphabet.upcase()
  
  #for every letter, add the shift (and subtract by input.size if over input.size)
  
  input.each_char.with_index do |letter, idx| 
    upper_flag = false  
    if alphabet.index(letter.downcase) == nil #not cap or lower letter
      output << letter
      next
    elsif alphabet_upper.index(letter) != nil #upper
      new_index = alphabet_upper.index(letter) + shift
      upper_flag = true
    else # lowercase
      new_index = alphabet.index(letter) + shift
    end

    if new_index >= alphabet.size
      new_index -= alphabet.size
    end

    if upper_flag
      output << alphabet_upper[new_index]
    else 
      output << alphabet[new_index]
    end
  
  end




  return output
end



