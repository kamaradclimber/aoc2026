#!/usr/bin/env ruby

def print_cost(chars)
  chars.size.times do |i|
    return i + 1 if chars[0..i].cycle(chars.size).to_a.join.start_with?(chars.join)
  end
  raise SuperWeird
end

# string -> string -> bool
def valid_instruction?(barcode, instructions)
  barcode.chars.each.with_index.all? do |c, i|
    next true if c == '?'

    c == instructions[i % instructions.size]
  end
end

def all_combinations(instructions)
  if instructions.size == 0
    ['']
  else
    rec = all_combinations(instructions[1..])
    prefixes = if instructions[0] == '?'
                 %w[r o y g b v]
               else
                 [instructions[0]]
               end
    prefixes.flat_map do |p|
      rec.map { |suffix| p + suffix }
    end
  end
end

def realistic_combinations(instructions, barcode)
  # make a first pass to settle the '?' to the obvious combination of any
  instructions.dup
  instructions.chars.each_with_index do |c, idx|
    next unless c == '?'

    iidx = idx
    while iidx < barcode.size
      if barcode[iidx] != '?'
        # forcing value
        instructions[idx] = barcode[iidx]
        break
      end
      iidx += instructions.size
    end
  end
  # puts "We move #{old_instructions} to #{instructions}"
  # we don't need to generate all combinations since the remaining ? means that the barcode contains ? on all positions that are multiple of that position of the instruction set
  # ac = all_combinations(instructions)
  # puts "Found #{ac.size} possible combinations"
  # ac
  [instructions]
end

def min_instruction_print(barcode)
  return 'r' if barcode == '?' * barcode.size

  barcode.size.times.each do |i|
    # puts "Trying all combinations of length #{i+1}"
    minimal_instruction_set = realistic_combinations(barcode[..i], barcode).find do |comb|
      # puts "Testing #{comb}"
      valid_instruction?(barcode, comb)
    end
    if minimal_instruction_set
      # puts "#{minimal_instruction_set} is a valid instruction set for #{barcode}, breaking"
      return minimal_instruction_set
    end
  end
end

part1 = File.read('day4.txt').split("\n").map do |barcode|
  min_instruction_print(barcode).size
end.sum

puts "Part1: #{part1}"

part2 = min_instruction_print(File.read('day4.txt').gsub("\n", '')).size

puts "Part2: #{part2}"
