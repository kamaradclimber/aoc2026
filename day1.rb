#!/usr/bin/env ruby
# frozen_string_literal: true

tally = File.read('day1.txt').split("\n").map(&:to_i).tally

part1 = tally.max_by(3) { |_k, count| count }.map(&:first).inject(:*)
part2 = tally.min_by(3) { |_k, count| count }.map(&:first).inject(:*)

puts "Part1: #{part1}"
puts "Part2: #{part2}"
