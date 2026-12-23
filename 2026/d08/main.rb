require 'set'
require 'benchmark'
seconds = Benchmark.realtime do
  sum1 = sum2 = 0
  @lines = File.readlines(ARGV[0]).map(&:strip).map {|x| x.split(" ")}

  seed = @lines[0][-1]
  sl = seed.length
  start = @lines[1][-1].to_i
  length = @lines[2][-1].to_i
  # puts "#{seed}, #{start}, #{length}"

  def sums(n)
    return n*(n+1)/2
  end

  # xx = ""
  i = 0
  while true do
    x = seed[i-1,i].reverse!
    seed = seed + x
    # puts seed
    puts i
    i+=1
    if sl + sums(i) >=length + start + 10000000
      break
    end
  end
  puts seed[start-1,length]
  puts "SUM: #{sum1}"
end
puts "took #{seconds.round(3)}s"

# 14142135
# 14142135
#    12312
#    14054