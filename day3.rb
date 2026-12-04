require_relative "day"
require_relative "solver"
require "minitest/autorun"

class Day3 < Day
  TREE = "#"

  def part1
    grid = input.split("\n").map { |line| line.split("") }
    row_size = grid.first.size
    col_size = grid.size
    squares = 0

    grid.each_with_index do |row, y|
      row.each_with_index do |thing, x|
        next if thing != TREE
        max_square_side = [row_size - x - 1, col_size - y - 1].min
        next if max_square_side <= 0

        max_square_side.times do |side_size|
          distance = side_size + 1

          other_corners = [
            grid[y][x + distance],
            grid[y + distance][x],
            grid[y + distance][x + distance]
          ]

          if other_corners.all? { |corner| corner == TREE }
            squares += 1
          end
        end
      end
    end
    
    squares
  end

  def part2
  end
end

class Day3Test < Minitest::Test
  def test_part1
    assert_equal 5, Day3.new("day3.example.txt").part1
  end
end

Solver.new(Day3).solve
