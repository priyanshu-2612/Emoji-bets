def get_bitmap(c)
  if c.match?(/\A[[:alpha:]]\z/)
    ALPHABET_6X6[c.to_sym]
  elsif c.match?(/\A[[:digit:]]\z/)
    NUMBERS_6X6[c.to_sym]
  else
    SPECIAL_6X6[c.to_sym]
  end
end