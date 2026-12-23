require 'set'
require 'benchmark'
seconds = Benchmark.realtime do
  sum1 = sum2 = 0
  lines = File.readlines(ARGV[0]).map(&:strip)

  def valid?(barcode, p)
    groups = Hash.new { |hash, key| hash[key] = Set.new }
    barcode.each_char.with_index {|v,i| groups[i%p] << v if v != '?' }
    groups.values.all? { |colors| colors.size == 1 }
  end

  sum1 = lines.sum {|line| (1..line.length).find { |p| valid?(line, p)}}

  puts
  puts "SUM: #{sum1}"
end
puts "took #{seconds.round(3)}s"