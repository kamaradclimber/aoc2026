#!/usr/bin/env ruby

INSTRUCTIONS = {}
INDIRECTS  = Set.new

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

def scan_for_indirect_ref(name)
  refs = []
  INDIRECTS << name
  File.read("day7.txt").split("\n").each do |line|
    case line
    when /(.+) is (\+|-)(\d+),(\+|-)(\d+) from #{name}/
      next if INDIRECTS.include?($1)
      raise "How to choose between the multiple references to #{name}? (1st ref is: #{refs.first}, 2nd ref is: #{line})" if refs.any?
      deltax = $3.to_i
      deltay = $5.to_i
      deltax = -deltax if $2 == "+" # attention signs are reversed
      deltay = -deltay if $4 == "+"
      ref = $1
      INSTRUCTIONS[name] = "#{deltax},#{deltay} from #{ref}"
      refs << line
    when /(.+) is between #{name} and (.+)/
      next if INDIRECTS.include?($2)
      raise "How to choose between the multiple references to #{name}? (1st ref is: #{refs.first}, 2nd ref is: #{line})" if refs.any?
      INSTRUCTIONS[name] = "#{$2}->#{$1}->"
      refs << line
    when /(.+) is between (.+) and #{name}/
      next if INDIRECTS.include?($2)
      raise "How to choose between the multiple references to #{name}? (1st ref is: #{refs.first}, 2nd ref is: #{line})" if refs.any?
      INSTRUCTIONS[name] = "#{$2}->#{$1}->"
      refs << line
    end
  end
  raise "Unable to find any reference to #{name} in the instructions" if refs == 0
end

def resolve(name)
  puts "Solving #{name}"
  case INSTRUCTIONS[name]
  when nil
    puts "There is no direct indication of #{name}"
    scan_for_indirect_ref(name)
    # now we should be able to retry
    resolve(name)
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
    INSTRUCTIONS[name] = [(xa+xb)/2.0, (ya+yb)/2.0]
  when /(.+)->(.+)->/
    xa, ya = resolve($1)
    xb, yb = resolve($2)
    INSTRUCTIONS[name] = [xa + (xb-xa)*2, ya+(yb-ya)*2]
  else
    raise "Unsupported type: #{INSTRUCTIONS[name]}"
  end
  # puts "#{name} is #{INSTRUCTIONS[name]}"
  INSTRUCTIONS[name]
end


part1 = resolve("SHOVEL").map(&:to_s).join(",")
puts "Part1: #{part1}"

part2 = resolve("X").map(&:to_s).join(",")
puts "Part2: #{part2}"
