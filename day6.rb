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

# Part1: let's find corners first, then find the point that is equidistant from 3 corners

square_size = Math.sqrt(links.size)
raise "Not a perfect square?" if (square_size ** 2).to_i != links.size
puts "Square has a size of #{square_size} (in lights) and #{square_size-1} in connection to traverse the side"

corners = links.select { |light_id, connections| connections.size == 2 }.keys
raise "Could not find the 4 corners" unless corners.size == 4


def shortest_paths(links, stop)
  PATHS ||= {}
  PATHS[stop] ||= _shortest_path(links, stop)
end

def _shortest_path(links, stop)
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

# Part2: let's find if light_id 2026 is inside the grid or on the sides
# then we'll compute the list of all coordinates that are on the "circles" of rayon d(2026, 1), d(2026, 2) and d(2026, 3). There should be only a single intersection

ASSIGNED_COORDS = {
  1 => [47, 30],
  2 => [29, 59],
  3 => [56, 35],
}

# return all coordinates that are at the right distance
def _circle_points(links, center, rayon)
  startx, starty = ASSIGNED_COORDS[center]
  y = starty
  x = startx - rayon
  res = Set.new
  res << [x,y]
  while x < startx
    x+=1
    y+=1
    res << [x,y]
  end
  while y > starty
    x+=1
    y-=1
    res << [x,y]
  end
  while x > startx
    x-=1
    y-=1
    res << [x,y]
  end
  while y < starty
    x-=1
    y+=1
    res << [x,y]
  end
  res
end

def coords_candidates(links, target)
  ASSIGNED_COORDS.keys.map do |light_id|
    _circle_points(links, light_id, shortest_paths(links, light_id)[target].size).to_set 
  end.reduce(:&)
end

puts "Potential coordinates for 2026 are large"
puts coords_candidates(links, 2026)


# weirdly coords_candidates(links, center, 2026) returns several candidates
# so we'll try remove possibilities because it seems many other light_id have only a single candidate
links.keys.each_with_index do |light_id, idx|
  if idx % 10 == 0
    light_id = 2026 # let's hack into the loop and try with 2026
  end
  coords = coords_candidates(links, light_id)
  ASSIGNED_COORDS[light_id] = coords.first if coords.size == 1
  puts "Our known coordinates contains now #{ASSIGNED_COORDS.size} elements" if coords.size == 1
  if light_id == 2026
    puts "Part2: #{coords.first.map(&:to_s).join(',')}"
    break if coords.size == 1
  end
end
