# lines = File.readlines('test')
lines = File.readlines('in')
hash = Hash.new 0
puts hash.default?
for l in lines
  hash[l.to_i] += 1
end
sorted = hash.sort_by { |_k, v| v }.to_h
puts sorted.keys[-3..-1].reduce(:*)
puts sorted.keys[0..2].reduce(:*)
