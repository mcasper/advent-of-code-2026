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
    grid = input.split("\n").map { |line| line.split("") }
    row_size = grid.first.size
    col_size = grid.size
    squares = 0

    grid.each_with_index do |row, y|
      row.each_with_index do |thing, x|
        next if thing != TREE
        max_square_side = [row_size - x - 1, col_size - y - 1].min

        if max_square_side > 0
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

        next if x == 0 && y == 0
        next if x == row_size - 1 && y == col_size - 1

        max_rotation_side = [row_size - x - 1, col_size - y - 1].max
        1.upto(max_rotation_side).each do |x_rot_half|
          1.upto(max_rotation_side).each do |y_rot_half|
            top_right_coords = [
              y + y_rot_half,
              x + x_rot_half,
            ]
            bottom_right_coords = [
              top_right_coords[0] + x_rot_half,
              top_right_coords[1] - y_rot_half,
            ]
            bottom_left_coords = [
              bottom_right_coords[0] - y_rot_half,
              bottom_right_coords[1] - x_rot_half
            ]

            next if [top_right_coords, bottom_right_coords, bottom_left_coords].flatten.any?(&:negative?)

            other_corners = [
              grid.fetch(top_right_coords[0], [])[top_right_coords[1]],
              grid.fetch(bottom_right_coords[0], [])[bottom_right_coords[1]],
              grid.fetch(bottom_left_coords[0], [])[bottom_left_coords[1]]
            ]

            if other_corners.all? { |corner| corner == TREE }
              squares += 1
            end
          end
        end
      end
    end
    
    squares
  end
end

class Day3Test < Minitest::Test
  def test_part1
    assert_equal 5, Day3.new("day3.example.txt").part1
  end

  def test_part2
    assert_equal 1, Day3.new("day3.example3.txt").part2
    assert_equal 6, Day3.new("day3.example4.txt").part2
    assert_equal 5, Day3.new("day3.example5.txt").part2
    assert_equal 196, Day3.new("day3.example2.txt").part2
  end
end

Solver.new(Day3).solve
