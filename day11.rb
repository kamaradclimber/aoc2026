#!/usr/bin/env ruby

acc = 2026

def condition?(cond, acc)
  case cond
  when / if acc < ([0-9-]+)/
    acc < $1.to_i
  when / if acc > ([0-9-]+)/
    acc > $1.to_i
  when /^$/, nil
    true
  else
    raise "Unsupported: '#{cond}'"
  end
end

File.read("day11.txt").split("\n").each do |line|
  puts "Applying #{line}"
  case line
  when /^acc = acc \+ ([0-9-]+)( if .+)?/
    acc += $1.to_i if condition?($2, acc)
  when /^acc = ([0-9-]+) - acc( if .+)?/
    acc = $1.to_i - acc if condition?($2, acc)
  else
    raise "Unsupported line: #{line}"
  end
  puts "acc is now #{acc}"
end

puts "Part1: #{acc}"
