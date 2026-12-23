require 'set'

sum1 = sum2 = 0
@grid = File.readlines(ARGV[0]).map(&:strip).map(&:chars)
@length = @grid.length
@all_nodes = []
@visited = []

# i up down
# j left right 
def check_square(node1,node2)
    i1,j1 = node1
    i2,j2 = node2
    jd=(j2-j1).abs
    id=(i2-i1).abs
    return  if (i1+jd) >= @length || (i2+jd) >= @length || (j1+id) >= @length || (j2+id) >= @length
    # print "#{node1}:: #{jd} -> #{i1+jd},#{j1+id}: #{@grid[i1+jd][j1+id]}\n"
    # print "#{node2}:: #{id} -> #{i2+jd},#{j2+id} #{@grid[i1+jd][j1+id]}\n"
    # puts "#####\n"

    if @grid[i1+jd][j1+id] == '#' && @grid[i2+jd][j2+id] == '#'
        return [i1+jd,j1+id], [i2+jd,j2+id]
    end
end

@grid.each_with_index do |line, i|
    nodes = []
    line.each_with_index do |c, j|
        if c == '#'
            @all_nodes <<  [i,j]
            nodes << [i, j]
        end
    end
    nodes.combination(2) do |a, b|
        sum1 += 1 if check_square(a, b)
    end
end

# print @all_nodes.combination(2).to_a
squares = []
@all_nodes.combination(2) do |a, b|
    c , d = check_square(a, b)
    if c && d
        s = [a,b,c,d].to_set
        if s.length == 4 && squares.include?(s)
            puts "SAME: #{s} in "
        else
            print "#{s} nor in in #{}"
            squares << s
            sum2 += 1
        end
    end
    puts
end
# print squares.uniq
puts
puts "PART 1: #{sum1}"
puts "PART 2: #{sum2}"

