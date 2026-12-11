#!/usr/bin/env ruby

# access will done with input[y][x]
input = File.read("day9.txt").split("\n").map do |line|
  line.chars
end

LEFT = 1
RIGHT = 2
TOP = 4
BOTTOM = 8

def count_flags(flags)
  [BOTTOM, TOP, LEFT, RIGHT].select do |f|
    flags & f != 0
  end.size
end

def guess_direction(flags)
  case flags
  when LEFT | RIGHT
    '-'
  when TOP | BOTTOM
    '|'
  when LEFT | TOP
    'J'
  when LEFT | BOTTOM
    '7'
  when RIGHT | TOP
    'L'
  when RIGHT | BOTTOM
    'F'
  else
    raise "Not implemented yet?"
  end
end

def one_guess_round(input)
  def guess(x, y, input)
    # returns [a combination of LEFT/RIGHT/TOP/BOTTOM that are connected to the current tile, a combination of LEFT/RIGHT/TOP/BOTTOM that are known to be disconnected]
    connected = 0
    disconnected = 0
    if y > 0
      case input[y-1][x]
      when '#', 'L', 'J', '-'
        disconnected |= TOP
      when '|', 'F', '7'
        connected |= TOP
      when '.'
        # nothing
      else
        raise "Unknown tile"
      end
    else
      disconnected |= TOP
    end
    if y < input.size - 1
      case input[y+1][x]
      when '#', '-', 'F', '7' 
        disconnected |= BOTTOM
      when '|', 'L', 'J'
        connected |= BOTTOM
      when '.'
        # nothing
      else
        raise "Unknown tile"
      end
    else
      disconnected |= BOTTOM
    end
    if x > 0
      case input[y][x-1]
      when '#', 'J', '7', '|'
        disconnected |= LEFT
      when '-', 'F', 'L'
        connected |= LEFT
      when '.'
        # nothing
      else
        raise "Unknown tile"
      end
    else
      disconnected |= LEFT
    end
    if x < input[y].size - 1
      case input[y][x+1]
      when '#', 'L', 'F', '|'
        disconnected |= RIGHT
      when '-', '7', 'J'
        connected |= RIGHT
      when '.'
        # nothing
      else
        raise "Unknown tile"
      end
    else
      disconnected |= RIGHT
    end
    [connected, disconnected]
  end

  new_guess = 0
  input.each_with_index do |line, y|
    line.each_with_index do |item, x|
      next if %w[# F 7 L J | -].include?(item)

      connected, disconnected = guess(x, y, input)
      case count_flags(connected)
      when 3, 4
        raise "That's impossible"
      when 0, 1
        # we can't deduce anything yet from connected
        case count_flags(disconnected)
        when 3, 4
          raise "That's impossible to have some many known disconnected neighbors"
        when 2 # the others *have to* be the connection even though we don't know their shape
          connected = disconnected ^ 15
          input[y][x] = guess_direction(connected)
          new_guess += 1
          puts "Guessed #{x},#{y} as #{input[y][x]}"
        end
      when 2
        input[y][x] = guess_direction(connected)
        new_guess += 1
        puts "Guessed #{x},#{y} as #{input[y][x]}"
      end
    end
  end
  new_guess
end

loop do
  break if one_guess_round(input) == 0
end

puts "Detected as many as we can"

def print(input)
  input.each do |line|
    puts line.
      join.
      tr('F', '┌').
      tr('7', '┐').
      tr('L', '└').
      tr('J', '┘').
      tr('-', '─').
      tr('|', '│').
      tr('.', '·')
  end
end

def print_time(input)
  time = 0
  input.each_with_index do |line, y|
    line.each_with_index do |item, x|
      factor = 1 + y + 1000 * x
      cost = { '|' => 2, '-' => 3, 'F' => 5, '7' => 7, 'L' => 11, 'J' => 13, '.' => 0, '#' => 0}[item]
      time += factor * cost
    end
  end
  time
end

print(input)

part1 = print_time(input)
puts "Part1: #{part1}"
