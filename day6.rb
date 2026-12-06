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
    0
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
