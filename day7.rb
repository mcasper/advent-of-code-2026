require_relative "day"
require_relative "solver"
require "minitest/autorun"

class Day7 < Day
  def part1
    graph = {}

    input.split("\n").each do |line|
      instruction = Instruction.parse(line)
      graph[instruction.subject] = instruction
    end

    compute_location(graph, "SHOVEL").join(",")
  end

  def part2
  end

  private

  def compute_location(graph, label)
    instruction = graph.fetch(label)
    return instruction.location if !instruction.location.nil?

    instruction.dependents.each { |dep| compute_location(graph, dep) }
    if instruction.dependents.any? { |dep| graph.fetch(dep).location.nil? }
      raise "Uh oh"
    end

    location = 
      case instruction.kind
      when "at"
        raise "How?"
      when "between"
        location_a = graph.fetch(instruction.dependents.first).location
        location_b = graph.fetch(instruction.dependents.last).location
        [
          (location_a.first + location_b.first) / 2,
          (location_a.last + location_b.last) / 2,
        ]
      when "from"
        from_label = instruction.dependents.first
        from_location = graph.fetch(from_label).location
        [
          from_location.first + instruction.delta.first,
          from_location.last + instruction.delta.last,
        ]
      else
        raise "Unknown kind #{instruction.kind}"
      end
    graph[label].location = location
    location
  end
end

class Instruction
  attr_reader :subject, :dependents, :kind, :delta
  attr_accessor :location

  def initialize(subject, dependents, kind, location: nil, delta: nil)
    @subject = subject
    @dependents = dependents
    @kind = kind
    @location = location
    @delta = delta
  end

  def solved?
    !@location.nil?
  end

  def self.parse(line)
    subject = line.split(" ").first

    if line.include?("is at")
      location = line.split(" ").last.split(",").map(&:to_i)
      Instruction.new(subject, [], "at", location:)
    elsif line.include?("is between")
      dependents = line.split(" between ").last.split(" and ")
      Instruction.new(subject, dependents, "between")
    elsif line.include?("from")
      parts = line.split(" ")
      delta = parts[2].split(",").map(&:to_i)
      dependant = parts.last
      Instruction.new(subject, [dependant], "from", delta:)
    else
      raise "Unrecognized line: '#{line}'"
    end
  end
end

class Day7Test < Minitest::Test
  def test_part1
    assert_equal "10185,13797", Day7.new("day7.example.txt").part1
  end

  def test_part2
    # assert_equal 9999, Day7.new("day7.example.txt").part2
  end
end

Solver.new(Day7).solve
