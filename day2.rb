#!/usr/bin/env ruby
# frozen_string_literal: true

sequence = 'roygbv'.chars

pos = { 'r' => 0, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5 }

current_position = 0

input = File.read('day2.txt').strip.chars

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

reserve = input.tally

current_position = 0
current_color = sequence[current_position % sequence.size]
shift = 0

loop do
  target_color = sequence[(pos[current_color] - shift) % sequence.size]
  r = reserve[target_color] || 0
  if r.positive?
    # puts "Current position is #{current_position}, shift is #{shift}"
    # puts "Moving by using all the #{target_color} available"
    current_position += distance(pos, current_color, target_color)
    # move by multiples of 6 (from one color to the next identical color)
    current_position += sequence.size * (r - 1)
    current_color = target_color
    reserve[target_color] = 0
    shift = 0
  end
  shift += 1
  break if shift > sequence.size
end

puts "Part2: #{current_position}"
