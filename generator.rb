require_relative './alphabets.rb'
require_relative './numbers.rb'
require_relative './specials.rb'
require_relative './utils.rb'

EMOJI = ":ruby:"
MODE = 'v'
str = gets.chomp
str.upcase!

puts str
final_str = ".\n"

if MODE == 'h'
  str.each_char do |s|
    arr =  get_bitmap(s)
    arr.each do |row|
      row.each do |c|
        char = c == 1 ? EMOJI : ' '*6
        final_str << char
      end
      final_str << "\n"
    end
  end

else
  arr = str.each_char.map{ |x| get_bitmap(x) }.inject { |matrix, block| matrix.zip(block).map(&:flatten) }
  arr.each do |row|
    row.each do |c|
      char = c == 1 ? EMOJI : ' '*6
      final_str << char
    end
    puts
    final_str << "\n"
  end
end

IO.popen('pbcopy', 'w') { |pipe| pipe.write(final_str) }