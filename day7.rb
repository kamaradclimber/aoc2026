#!/usr/bin/env ruby

INSTRUCTIONS = {}

File.read("day7.txt").split("\n").each do |line|
  case line
  when /^(.+) is at (\d+),(\d+)$/
    INSTRUCTIONS[$1] = [$2.to_i, $3.to_i]
  when /^(.+) is (.+)$/
    INSTRUCTIONS[$1] = $2
  else
    raise "Unsupported line type: #{line}"
  end
end

puts "Found #{INSTRUCTIONS.size} instructions, and #{INSTRUCTIONS.size} points with exact INSTRUCTIONS"

def resolve(name)
  case INSTRUCTIONS[name]
  when Array # known coordinates
    INSTRUCTIONS[name]
  when /(\+|-)(\d+),(\+|-)(\d+) from (.+)$/
    deltax = $2.to_i
    deltay = $4.to_i
    deltax = -deltax if $1 == "-"
    deltay = -deltay if $3 == "-"
    ref = $5
    x, y = resolve(ref)
    INSTRUCTIONS[name] = [x+deltax, y+deltay]
  when /between (.+) and (.+)$/
    xa,ya = resolve($1)
    xb, yb = resolve($2)
    INSTRUCTIONS[name] = [(xa+xb)/2, (ya+yb)/2]
  else
    raise "Unsupported type"
  end
  # puts "#{name} is #{INSTRUCTIONS[name]}"
  INSTRUCTIONS[name]
end


part1 = resolve("SHOVEL")

puts part1.map(&:to_s).join(",")
