require 'set'
require 'benchmark'
seconds = Benchmark.realtime do
  sum1 = sum2 = 0
  @grid = File.readlines(ARGV[0]).map(&:strip).map(&:chars)
  @length = @grid.length

  @nodes = {}
  @visited = []

    def check_nejbrs(node)

    end
  # I - up down, J - left right
  @grid.each_with_index do |line, i|
    line.each_with_index do |c, j|
      @nodes[[i,j]] << options()  
    end
  end
  # . options are all []
  # # no options
  # F - down, left
  # J - up, right
  # L up left
  # 7 down, left
  # | up, down
  # - down, up

  # up [-1,1], down [1,0], left [0,-1], right: [0,1]

  # print @grid
  queue = Queue.new
  queue << [0,0]
    
  while !queue.empty?
    node = queue.pop
    print node

  end

  puts
  puts "SUM: #{sum1}"
end
puts "took #{seconds.round(3)}s"
