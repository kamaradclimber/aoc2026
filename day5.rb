#!/usr/bin/env ruby

class Button
  def initialize(apply, s)
    @apply = apply
    @s = s
  end

  def apply(value)
    @apply.call(value)
  end

  def to_s
    @s
  end
end

buttons = File.read("day5.txt").split(" ").map(&:strip).map do |button_as_string|
  case button_as_string
  when /\[(\d)\]/
    v = $1
    Button.new(->(value) { value * 10 + v.to_i }, button_as_string)
  when /\[\*(\d)\]/
    v = $1
    Button.new(->(value) { value * v.to_i }, button_as_string)
  when %r{\[/(\d)\]}
    v = $1
    raise ArgumentError if v == 0
    Button.new(->(value) { value / v.to_i }, button_as_string)
  when /\[(\d)->(\d)\]/
    v = $1
    w = $2
    Button.new(->(value) { value.to_s.gsub(v, w).to_i }, button_as_string)
  when /\[oct\]/
    Button.new(->(value) { value.to_s(8).to_i }, button_as_string)
  when /\[bksp\]/
    Button.new(->(value) { value / 10 }, button_as_string)
  end
end

attempts = Set.new
[1, 2, 3].each do |max_button_press|
  buttons.repeated_combination(max_button_press).each do |subset|
    subset.permutation.each do |perm|
      attempts << perm
    end
  end
end
puts "There are #{attempts.size} combinations of maximum 3 button presses" 

part1 = attempts.map do |attempt|
  res = attempt.inject(0) { |memo, el| el.apply(memo) }
  # puts "We can reach #{res} with #{attempt.map(&:to_s).join}" if res > 0
  res
end.uniq.sum

puts "Part1: #{part1}"

to_explore = [0]
explored = Set.new

until to_explore.empty?
  n = to_explore.shift
  buttons.each do |b|
    nn = b.apply(n)
    next if nn > 9999
    to_explore.push(nn) unless explored.include?(nn) || to_explore.include?(nn)
  end
  explored << n
end

puts "Part2: #{explored.sum}"
