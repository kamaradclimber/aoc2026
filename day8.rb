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

part1 = string[pass_start-1..pass_start-1+pass_length-1]

puts "Part1: #{part1}"

pass_start+=100000000000000
string = seed
iteration = 1

# at step n, size of the string should be <seed.size> + n * (n+1) / 2

# let's compute the step at which we are sure to have the password
def necessary_steps_to_read_position(pos, seed)
  c = (pos - seed.size) * 2
  discriminant = 1 + 4 * c
  right_zero = (-1 + Math.sqrt(discriminant))/2
  right_zero.ceil.to_i
end

step = necessary_steps_to_read_position(pass_start+pass_length, seed)
puts "Length at step #{step} will be #{(step**2 + step )/2 + seed.size}. Compared to the positions we want to read: #{pass_start}..#{pass_start+pass_length}"

def compute_pos(pos, seed)
  return seed[pos-1] if pos <= seed.size

  step = necessary_steps_to_read_position(pos, seed)
  size_of_string_at_step = (step**2+step)/2 + seed.size
  # puts "Length at step #{step} will be #{size_of_string_at_step}. Compared to the positions we want to read: #{pos}"
  shift_to_the_end = size_of_string_at_step - pos
  # puts "Pos #{pos} appear at step #{step} and is equal to the pos #{step+shift_to_the_end} of the string at step #{step-1}"
  compute_pos(step+shift_to_the_end, seed)
end

# puts compute_pos(1, seed)
# puts compute_pos(2, seed)
# puts compute_pos(6, seed)
# puts compute_pos(26, seed)
# puts compute_pos(60, seed)
part2 = pass_length.times.map do |shift|
  compute_pos(pass_start + shift, seed)
end.join

puts "Part2: #{part2}"
