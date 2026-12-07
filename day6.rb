require_relative "day"
require_relative "solver"
require "minitest/autorun"

class Day6 < Day
  def part1
    poles = {}

    input.split("\n").each do |line|
      pole, connections = line.split("-")

      poles[pole] ||= []
      poles[pole] += connections.split(",")
      poles[pole].uniq!

      connections.split(",").each do |connection|
        poles[connection] ||= []
        poles[connection] << pole
        poles[connection].uniq!
      end
    end

    seen = []
    current_ring = poles.filter { |pole, connections| connections.size < 4 }

    while current_ring.size > 1
      next_ring_keys = []

      current_ring.each do |pole, connections|
        connections.each do |connection|
          next if current_ring.keys.include?(connection)
          next if seen.include?(connection)
          next_ring_keys << connection
        end
      end

      next_ring_keys.uniq!
      seen += current_ring.keys
      current_ring = poles.filter { |pole, connections| next_ring_keys.include?(pole) }
    end

    current_ring.keys.first.to_i
  end

  def part2
    poles = {}

    input.split("\n").each do |line|
      pole, connections = line.split("-")

      poles[pole] ||= []
      poles[pole] += connections.split(",")
      poles[pole].uniq!

      connections.split(",").each do |connection|
        poles[connection] ||= []
        poles[connection] << pole
        poles[connection].uniq!
      end
    end

    grids = build_all_grids(poles)

    grids.each do |grid|
      answer = check_grid(grid)
      if !answer.nil?
        year_coord = find_coord(grid, 2026)
        # require "pry"; binding.pry
        return "#{year_coord[0] + answer[0]}, #{year_coord[1] + answer[1]}"
      end

      rotated_grid = rotate_clockwise_90(grid)
      answer = check_grid(rotated_grid)
      if !answer.nil?
        year_coord = find_coord(rotated_grid, 2026)
        # require "pry"; binding.pry
        return "#{year_coord[0] + answer[0]}, #{year_coord[1] + answer[1]}"
      end

      rotated_grid = rotate_clockwise_90(rotated_grid)
      answer = check_grid(rotated_grid)
      if !answer.nil?
        year_coord = find_coord(rotated_grid, 2026)
        # require "pry"; binding.pry
        return "#{year_coord[0] + answer[0]}, #{year_coord[1] + answer[1]}"
      end

      rotated_grid = rotate_clockwise_90(rotated_grid)
      answer = check_grid(rotated_grid)
      if !answer.nil?
        year_coord = find_coord(rotated_grid, 2026)
        # require "pry"; binding.pry
        return "#{year_coord[0] + answer[0]}, #{year_coord[1] + answer[1]}"
      end
    end

    raise "Sad"
  end

  def check_grid(grid)
    desired_one = [47, 30]
    desired_two = [29, 59]
    desired_three = [56, 35]

    one_coord = find_coord(grid, 1)
    x_shift, y_shift = [desired_one[0] - one_coord[0], desired_one[1] - one_coord[1]]

    two_coord = find_coord(grid, 2)
    two_coord = [
      two_coord[0] + x_shift,
      two_coord[1] + y_shift,
    ]
    three_coord = find_coord(grid, 3)
    three_coord = [
      three_coord[0] + x_shift,
      three_coord[1] + y_shift,
    ]

    if two_coord == desired_two && three_coord == desired_three
      [x_shift, y_shift]
    else
      nil
    end
  end

  def rotate_clockwise_90(grid)
    grid.transpose.map(&:reverse)
  end

  def find_coord(grid, id)
    grid.each_with_index do |row, y|
      row.each_with_index do |pole, x|
        if pole == id.to_s
          return [x, y]
        end
      end
    end
  end

  def build_all_grids(poles)
    corners = poles.filter { |p, connections| connections.size == 2 }.keys

    corners.flat_map do |corner|
      poles[corner].map do |next_pole|
        build_grid(poles, corner, next_pole)
      end
    end
  end

  def build_grid(poles, initial_top_left, initial_next_pole)
    seen = []
    current_ring = poles.filter { |pole, connections| connections.size < 4 }
    rings = [current_ring.keys]

    while current_ring.size > 1
      next_ring_keys = []

      current_ring.each do |pole, connections|
        connections.each do |connection|
          next if current_ring.keys.include?(connection)
          next if seen.include?(connection)
          next_ring_keys << connection
        end
      end

      next_ring_keys.uniq!
      seen += current_ring.keys
      rings << next_ring_keys
      current_ring = poles.filter { |pole, connections| next_ring_keys.include?(pole) }
    end

    grid_side_length = ((rings.first.size - 4) / 4) + 2
    grid =
      grid_side_length.times.map do
        grid_side_length.times.map do
          nil
        end
      end

    offset = 0
    outer_ring = rings.first
    corners = outer_ring.filter { |p| poles[p].count == 2 }
    top_left = initial_top_left
    seen = [top_left]

    x = offset
    y = offset
    grid[y][x] = top_left
    x += 1

    # Top Row
    next_pole = initial_next_pole
    seen << next_pole
    while !corners.include?(next_pole)
      grid[y][x] = next_pole
      x += 1
      candidates = poles[next_pole].filter { |c| outer_ring.include?(c) && !seen.include?(c) }
      if candidates.size > 1
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
    grid[y][x] = next_pole


    # Right Column
    candidates = poles[next_pole].filter { |c| outer_ring.include?(c) && !seen.include?(c) }
    if candidates.size > 1
      raise "Wat"
    end
    next_pole = candidates.first
    seen << next_pole
    y += 1

    while !corners.include?(next_pole)
      grid[y][x] = next_pole
      y += 1
      candidates = poles[next_pole].filter { |c| outer_ring.include?(c) && !seen.include?(c) }
      if candidates.size > 1
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
    grid[y][x] = next_pole

    # Bottom Row
    candidates = poles[next_pole].filter { |c| outer_ring.include?(c) && !seen.include?(c) }
    if candidates.size > 1
      raise "Wat"
    end
    next_pole = candidates.first
    seen << next_pole
    x -= 1

    while !corners.include?(next_pole)
      grid[y][x] = next_pole
      x -= 1
      candidates = poles[next_pole].filter { |c| outer_ring.include?(c) && !seen.include?(c) }
      if candidates.size > 1
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
    grid[y][x] = next_pole

    # Left Column
    candidates = poles[next_pole].filter { |c| outer_ring.include?(c) && !seen.include?(c) }
    if candidates.size > 1
      raise "Wat"
    end
    next_pole = candidates.first
    seen << next_pole
    y -= 1

    while !corners.include?(next_pole) && !next_pole.nil?
      grid[y][x] = next_pole
      y -= 1
      candidates = poles[next_pole].filter { |c| outer_ring.include?(c) && !seen.include?(c) }
      if candidates.size > 1
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
    offset += 1

    rings[1..-1].each do |ring|
      if ring.size == 1
        grid[offset][offset] = ring.first
        next
      end

      layout_ring(ring, grid, poles, seen, offset)
      offset += 1
    end

    grid
  end

  def layout_ring(ring, grid, poles, seed, offset)
    side_size = ((ring.size - 4) / 4) + 2
    deltas = [
      [offset - 1, offset],
      [offset + side_size, offset],
      [offset - 1, offset + side_size - 1],
      [offset + side_size, offset + side_size - 1],
    ]
    corners = 
      deltas.map do |delta|
        connector = grid[delta[1]][delta[0]]
        candidates = poles[connector].filter { |c| ring.include?(c) }
        if candidates.size != 1
          require "pry"; binding.pry
          raise "Blegh"
        end
        candidates.first
      end

    top_left_connector = grid[offset][offset-1]
    top_left_candidates = poles[top_left_connector].filter { |c| ring.include?(c) }
    if top_left_candidates.size != 1
      raise "Blegh"
    end
    top_left = top_left_candidates.first
    seen = [top_left]

    x = offset
    y = offset
    grid[y][x] = top_left
    x += 1

    # Top Row
    next_pole = poles[top_left].filter { |c| ring.include?(c) && poles[grid[y-1][x]].include?(c) }.tap {|cs| raise "Darn" if cs.size != 1 }.first
    seen << next_pole
    while !corners.include?(next_pole)
      grid[y][x] = next_pole
      x += 1
      candidates = poles[next_pole].filter { |c| ring.include?(c) && !seen.include?(c) }
      if candidates.size != 1
        require "pry"; binding.pry
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
    grid[y][x] = next_pole

    # Right Column
    candidates = poles[next_pole].filter { |c| ring.include?(c) && !seen.include?(c) }
    if candidates.size > 1
      raise "Wat"
    end
    next_pole = candidates.first
    seen << next_pole
    y += 1

    while !corners.include?(next_pole)
      grid[y][x] = next_pole
      y += 1
      candidates = poles[next_pole].filter { |c| ring.include?(c) && !seen.include?(c) }
      if candidates.size > 1
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
    grid[y][x] = next_pole

    # Bottom Row
    candidates = poles[next_pole].filter { |c| ring.include?(c) && !seen.include?(c) }
    if candidates.size > 1
      raise "Wat"
    end
    next_pole = candidates.first
    seen << next_pole
    x -= 1

    while !corners.include?(next_pole)
      grid[y][x] = next_pole
      x -= 1
      candidates = poles[next_pole].filter { |c| ring.include?(c) && !seen.include?(c) }
      if candidates.size > 1
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
    grid[y][x] = next_pole

    # Left Column
    candidates = poles[next_pole].filter { |c| ring.include?(c) && !seen.include?(c) }
    if candidates.size > 1
      raise "Wat"
    end
    next_pole = candidates.first
    seen << next_pole
    y -= 1

    while !corners.include?(next_pole) && !next_pole.nil?
      grid[y][x] = next_pole
      y -= 1
      candidates = poles[next_pole].filter { |c| ring.include?(c) && !seen.include?(c) }
      if candidates.size > 1
        raise "Wat"
      end
      next_pole = candidates.first
      seen << next_pole
    end
  end

  def print_grid(grid)
    puts
    grid.each_with_index do |row, i|
      puts row.map { |s| s || "?" }.join("-")
      if i != grid.size-1
        puts row.map { |_| "|" }.join(" ")
      end
    end
  end
end

class Day6Test < Minitest::Test
  def test_part1
    assert_equal 6, Day6.new("day6.example.txt").part1
  end

  def test_part2
    # assert_equal 9999, Day6.new("day6.example.txt").part2
  end
end

Solver.new(Day6).solve
