#!/usr/bin/env ruby

require 'set'

# forest is a list of Sets. Each item is a line. Each line is represented by a set of its trees
forest = []

File.read("day3.txt").split("\n").map(&:chars).each_with_index do |line, y|
  l = Set.new
  forest << l
  line.each_with_index do |c, x|
    l << x if c == '#'
  end
end

max_y = forest.size
max_x = File.read("day3.txt").split("\n").first.size

square_count = 0

forest.each_with_index do |line, y|
  line.each do |x|
    # we need to count squares that have x,y as top-left corner
    line.drop_while { |xx| xx <= x }.each do |xx|
      potential_square_size = xx - x
      next unless y+potential_square_size < forest.size
      next unless forest[y+potential_square_size].include?(x) 
      next unless forest[y+potential_square_size].include?(xx) 
      # puts "Found a square (x=#{x},y=#{y}) of size #{potential_square_size}"
      square_count += 1
    end
  end
end

puts "Part1: #{square_count}"
