#!/usr/bin/env ruby
# frozen_string_literal: true

require 'set'

forest = Set.new

File.read('day3.txt').split("\n").map(&:chars).each_with_index do |line, y|
  line.each_with_index do |c, x|
    forest << [x, y] if c == '#'
  end
end

File.read('day3.txt').split("\n").first.size
File.read('day3.txt').split("\n").size

square_count = 0
any_square_count = 0

forest.each do |x, y|
  # we need to count squares that have x,y as top-left corner
  # puts "Trying with (#{x}, #{y}) as top corner"
  forest.drop_while { |xx, yy| yy < y || xx <= x }.each do |xx, yy|
    # xx,yy is the 2nd corner of our attempted square
    next if xx <= x || yy < y

    # puts "  Testing if 2nd corner could be #{xx},#{yy}"
    x_delta = xx - x
    y_delta = yy - y
    next unless forest.include?([x - y_delta, y + x_delta])
    next unless forest.include?([xx - y_delta, yy + x_delta])

    # puts "  -> New square found!"
    any_square_count += 1
    square_count += 1 if yy == y
  end
end

puts "Part1: #{square_count}"
puts "Part2: #{any_square_count}"
