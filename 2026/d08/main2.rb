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

  def sums(s,p)
    # return n*(n+1)/2
      # n(n+1)/2 = p − s
      # return (Integer.sqrt(1+8*(p-s)))/2
      return (Integer.sqrt(1+8*(p-s)))/2

  end

  puts sums(sl,2)

end
