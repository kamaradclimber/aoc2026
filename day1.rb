#!/usr/bin/env ruby

t = File.read("day1.txt").split("\n").map(&:to_i).tally.max_by(3) { |k,count| count }.map(&:first).inject(:*)

puts t
