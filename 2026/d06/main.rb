require 'set'
require 'benchmark'
seconds = Benchmark.realtime do
  sum1 = sum2 = 0
  lines = File.readlines(ARGV[0]).map(&:strip)
  
  # print lines
  hash2 = Hash.new { |h, k| h[k] = [] }
  hash3 = Hash.new { |h, k| h[k] = [] }
  lines.each do |line|
    node, nodes = line.split("-")
    node = node.to_i
    nodes = nodes.split(',').map {|x| x.to_i }
    hash2[node].concat(nodes)
    nodes.each do |nnode|
      hash2[nnode] << node
    end
  end
  
  while hash2.keys.length > 1 do
    remove = hash2.select {|_,v| v.length < 4 }.to_a.map {|x| x[0]}
    hash2.delete_if { |key, value| value.length < 4 }
    hash2.each do |k,v|
      hash2[k] = v - remove
    end
  end  
  print hash2.keys
end

lines.each do |line|
  
end
puts "took #{seconds.round(3)}s"