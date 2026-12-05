require_relative "day"
require_relative "solver"
require "minitest/autorun"

class Day5 < Day
  def part1
    buttons = input.split(" ")
    permutations = get_button_combos(buttons)

    nums = 
      permutations.map do |permutation|
        microwave = Microwave.new
        permutation.each do |button|
          microwave.press(button)
        end
        microwave.display
      end.uniq

    nums.sum
  end

  def part2
    0
  end
end

def get_button_combos(buttons)
  perms = [[]]

  buttons.each do |button_one|
    perms << [button_one]

    buttons.each do |button_two|
      perms << [button_one, button_two]

      buttons.each do |button_three|
        perms << [button_one, button_two, button_three]
      end
    end
  end

  perms
end

class Microwave
  attr_reader :display

  def initialize
    @display = 0
  end

  def press(button)
    stripped = button.gsub(/[\[\]]/, "")

    new_value = 
      if stripped.start_with?("*")
        @display * stripped[1..].to_i
      elsif stripped.start_with?("/")
        (@display.to_f / stripped[1..].to_i).floor
      elsif stripped.include?("->")
        from, to = stripped.split("->")
        @display.to_s.gsub(from, to).to_i
      elsif stripped == "oct"
        @display.to_s(8).to_i
      elsif stripped == "bksp"
        if @display < 10
          0
        else
          @display.to_s[0..@display.to_s.size-2].to_i
        end
      elsif stripped.match?(/^\d+$/)
        if @display.zero?
          stripped.to_i
        else
          (@display.to_s + stripped).to_i
        end
      else
        raise "Unable to handle button #{button}"
      end

    @display = new_value
  end
end

class Day5Test < Minitest::Test
  def test_part1
    assert_equal 4268, Day5.new("day5.example.txt").part1
  end

  def test_part2
    # assert_equal 16, Day5.new("day5.example2.txt").part2
  end
end

Solver.new(Day5).solve
