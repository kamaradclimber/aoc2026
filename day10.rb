#!/usr/bin/env ruby

regions = File.read("day10.txt").split("\n\n").map do |region_text|
  start_positions = []
  shelter_positions = []
  region = region_text.split("\n").each_with_index.map do |line, y|
    line.chars.each_with_index.map do |char, x|
      case char
      when '@'
        start_positions << [x,y]
        '.'
      when 'S'
        shelter_positions << [x,y]
        'S'
      else
        char
      end
    end
  end
  [region, start_positions, shelter_positions]
end

def neighbors(region, x, y)
  [
    [x-1,y],
    [x+1,y],
    [x,y-1],
    [x,y+1]
  ].select do |a,b|
    b >=0 && b < region.size && a >=0 && a < region[b].size && region[b][a] != '#'
  end
end

def minimum_instructions(region, start_positions, shelter_positions)
  paths_by_starting_point = start_positions.map do |x,y|
    # let's compute the shortest paths from x,y
    # <TODO: implement dijkstra here, the list of neighbors for a given position is given by the neighbors function>
    distances = { [x,y] => 0 }
    previous = {}
    visited = {}
    until (pending = distances.reject { |position, _| visited.key?(position) }).empty?
      position, distance = pending.min_by { |_, d| d }
      visited[position] = true
      neighbors(region, *position).each do |neighbor|
        new_distance = distance + 1
        next if distances.key?(neighbor) && distances[neighbor] <= new_distance
        distances[neighbor] = new_distance
        previous[neighbor] = position
      end
    end
    paths = distances.keys.to_h do |destination|
      path = [destination]
      path.unshift(previous[path.first]) while path.first != [x,y]
      [destination, path]
    end
    [[x,y], paths]
  end.to_h
  # start_arrivals = shelter_positions.permutation(start_positions.size).map { |dests| start_positions.zip(dests) }
  # puts "Need to evaluate #{start_arrivals.size} combination"
  # hack: here we cheat a bit by seing regions are always segmented zones so we don't have to evaluate all combinations
  start_arrivals = [start_positions.zip(shelter_positions)]
  start_arrivals.map do |pairs|
    pairs.map do |start_position, shelter_position|
      if paths_by_starting_point[start_position][shelter_position]
        paths_by_starting_point[start_position][shelter_position].size - 1
      else
        Float::INFINITY
      end
    end.sum
  end.min
end

part1 = regions.map do |region, start_positions, shelter_positions|
  p = minimum_instructions(region, start_positions, shelter_positions)
  puts p
  p
end.reduce(&:*)

puts "Part1: #{part1}"
