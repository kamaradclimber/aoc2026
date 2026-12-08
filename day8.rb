#!/usr/bin/env ruby

File.read("day8.txt") =~ /Seed: (.+)\nPassword start: (\d+)\nPassword length: (\d+)/
seed = $1
pass_start = $2.to_i
pass_length = $3.to_i

string = seed
iteration = 1
loop do
  suffix = string[iteration-1..iteration-1+iteration-1].reverse
  puts "Adding #{suffix} at the end"
  string += suffix
  iteration += 1
  break if string.size >= pass_start + pass_length
end

puts string[pass_start-1..pass_start-1+pass_length-1]
