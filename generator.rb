require_relative './alphabets.rb'

EMOJI = ":mario_luigi_dance:"
MODE = 'v'
str = gets.chomp
str.upcase!

puts str
final_str = ".\n"

if MODE == 'h'
  str.each_char do |s|
    arr = ALPHABET_6X6[s.to_sym]
    arr.each do |row|
      row.each do |c|
        char = c == 1 ? EMOJI : ' '*6
        final_str << char
      end
      final_str << "\n"
    end
  end

else
  arr = str.each_char.map{ |x| ALPHABET_6X6[x.to_sym] }.inject { |matrix, block| matrix.zip(block).map(&:flatten) }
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