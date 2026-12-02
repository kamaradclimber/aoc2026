#!/usr/bin/env ruby

sequence = "roygbv".chars

pos = { 'r' => 0, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5 }

current_position = 0

input = File.read("day2.txt").strip.chars

def distance(pos, current_color, new_color)
  d = pos[new_color] - pos[current_color]
  if d <= 0
    d + pos.size
  else
    d
  end
end

input.each do |c|
  current_char = sequence[current_position % sequence.size]
  progress = distance(pos, current_char, c)
  current_position += progress
end

puts "Part1: #{current_position}"
