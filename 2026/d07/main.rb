require 'set'
require 'benchmark'
seconds = Benchmark.realtime do
  sum1 = sum2 = 0
  @lines = File.readlines(ARGV[0]).map(&:strip).map {|x| x.split(" ")}

  @nodes = {}
  
  def qwe(id)
    queue = Queue.new
    queue << @lines.select {|x| x[0] == id }[0]
    
    while !queue.empty?
      line = queue.pop
      puts "Processing #{line}"
      if @nodes.keys.include?("X")
        puts "X: #{@nodes["X"]}"
        exit
      end
      return if line.nil? 
      if line.include?("at")
        # Store value for specific nide
        v1,v2 = line[3].split(',')
        @nodes[line[0]] = [v1.to_i, v2.to_i]
      end
      if line.include?("from")
        # Send both to queue if second node is not knwn if its known resolve this one as well
        if @nodes.keys.include?(line[4])
          n1,n2 = line[2].split(',')
          @nodes[line[0]] = [n1.to_i + @nodes[line[4]][0], n2.to_i + @nodes[line[4]][1]]
        else
          queue << @lines.select {|x| x[0] == line[4] }[0]
          queue << line
        end

      end
      if line.include?("between")
        # Check if both are resolved if not send original and the unlnowns back to queue
        n1 = line[3]
        n2 = line[5]
        if @nodes.keys.include?(n1) && @nodes.keys.include?(n2)
          # reslove this line.
          @nodes[line[0]] = [(@nodes[n1][0]+@nodes[n2][0])/2,(@nodes[n1][1]+@nodes[n2][1])/2]
        else
          queue << @lines.select {|x| x[0] == n1 }[0] unless @nodes.keys.include?(n1)
          queue << @lines.select {|x| x[0] == n2 }[0] unless @nodes.keys.include?(n2)
          queue << line
        end
      end
    end
  end

  qwe("SHOVEL")
  puts "#{@nodes["SHOVEL"]}"
  # puts "#{@nodes.keys.length}, #{@lines.length}"
  puts 
  

  

  puts
  puts "SUM: #{sum1}"
end
puts "took #{seconds.round(3)}s"