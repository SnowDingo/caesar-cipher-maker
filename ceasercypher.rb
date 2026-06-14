
#https://www.ascii-code.com
#Version 1:
# def caesar_cipher(context, shiftnum)
#   result = ""
#   i=0
#   until i>=context.length
#     # this shovel operator already contains the result = result + part.
#     if(letter.eql?("z")==false && letter.eql?("Z")==false )
#       result << (letter.ord+shiftnum).chr
#     elsif (letter.eql?("Z"))
#       result<< (letter.ord+shiftnum -26).chr
#     else
#       result<< (letter.ord+shiftnum -26).chr
#     end
#     i=i+1
#   end
#   return result
# end
# 

def caesar_cipher(context, shiftnum)
  result = ""
  i=0
  until i>=context.length
    letter=context[i]
    
    if letter.ord < 65 
      result << letter
    elsif(letter.ord <=122 && letter.ord>=97)
      if(letter.ord+shiftnum>122)
        result << (letter.ord+shiftnum - 26).chr
      else
        result << (letter.ord+shiftnum).chr
      end
    elsif(letter.ord >=65 && letter.ord<=90)
      if(letter.ord+shiftnum>90)
        result << (letter.ord+shiftnum - 26).chr
      else
        result << (letter.ord+shiftnum).chr
      end
    end
      
    
    i=i+1
  end
  return result
end
puts("= RUBY Caesar Cipher Maker =")
print("please enter the text you want to encrypt: ")
context= gets.chomp()
print("Please enter the shift number: ")
shiftnum = gets.chomp()
puts(caesar_cipher(context.to_s, shiftnum.to_i))
