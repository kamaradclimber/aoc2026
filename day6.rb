#!/usr/bin/env ruby

links = {}

File.read("day6.txt").split("\n").each do |line|
  case line
  when /(\d+)-(.+)/
    origin = $1.to_i
    dests = $2.split(",").map(&:to_i)
    links[origin] ||= Set.new
    dests.each do |dest|
      links[dest] ||= Set.new
      links[dest] << origin
      links[origin] << dest
    end
  else
    raise "weird line: #{line}"
  end
end

# Part1: let's find a corner first

square_size = Math.sqrt(links.size)
raise "Not a perfect square?" if (square_size ** 2).to_i != links.size
puts "Square has a size of #{square_size} (in lights) and #{square_size-1} in connection to traverse the side"

corners = links.select { |light_id, connections| connections.size == 2 }.keys
raise "Could not find the 4 corners" unless corners.size == 4


def shortest_paths(links, stop)
  short_path = {stop => []}
  to_explore = [stop]
  while to_explore.any?
    n = to_explore.shift
    links[n].each do |nn|
      next if short_path.key?(nn) # we already found a shorter path
      short_path[nn] = [n] + short_path[n]
      to_explore << nn
    end
  end
  short_path
end

paths = shortest_paths(links, corners.first)

corners[1..].each do |c|
  puts "Distance from #{c} to #{corners.first} is #{paths[c].size}"
end

equidistance = paths.transform_values(&:size)

[1, 2].each do |cid|
  shortest_paths(links, corners[cid]).each do |light_id, path|
    equidistance[light_id] = nil if path.size != equidistance[light_id]
  end
end

light_id, _ =equidistance.find { |_, distance| distance != nil }

puts "Part1: #{light_id}"
