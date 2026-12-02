#!/usr/bin/env ruby

tally = File.read("day1.txt").split("\n").map(&:to_i).tally

part1 = tally.max_by(3) { |k,count| count }.map(&:first).inject(:*)
part2 = tally.min_by(3) { |k,count| count }.map(&:first).inject(:*)

puts "Part1: #{part1}"
puts "Part2: #{part2}"
