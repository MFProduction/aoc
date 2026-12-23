val = ["r", "o", "y", "g", "b", "v"]
colors = File.read('in').strip.chars.map{|l| val.find_index(l)}
sorted = colors.map{|c| c == 0 ? 6 : c}.sort.reverse
next_color1 = next_color2 = sum1 = sum2 = 0

def step(sum, color, next_color)
  sum += (color - next_color) %6 == 0 ? 6 : (color - next_color) %6
  next_color = color
  return sum, next_color
end

for i in colors.length.times do
  sum1, next_color1 = step(sum1, colors[i], next_color1)
  sum2, next_color2 = step(sum2, sorted[i], next_color2)
end

puts "PART 1: #{sum1}"
puts "PART 2: #{sum2}"


# AI suggesions
# colors = File.read('in').strip.chars.map { "roygbv".index(it) }

# def cost(seg) = [0, *seg].each_cons(2).sum { |a,b| (b - a - 1) % 6 + 1}

# puts "PART 1: #{cost(colors)}"
# puts "PART 2: #{cost(colors.sort_by { -_1 % 6 })}"