require_relative "day"
require_relative "solver"
require "minitest/autorun"

class Day4 < Day
  def part1
    barcodes = input.split

    barcodes.map do |barcode|
      minimum_instruction = find_minimum_instruction(barcode)
      minimum_instruction.size
    end.sum
  end

  def part2
  end

  private

  def all_colors
   ["r", "o", "y", "g", "b", "v"]
  end

  def find_minimum_instruction(barcode)
    search_space = if barcode[0] == "?"
                     all_colors
                   else
                     [barcode[0]]
                   end
    search_space.each do |s|
      if valid_instruction?(barcode, s)
        return "r"
      end
    end

    shortest_instruction = nil

    while shortest_instruction.nil?
      next_gen = []

      search_space.each do |space|
        next_barcode_char = barcode[space.size]
        if next_barcode_char.nil?
          raise "How?"
        end

        next_set = if next_barcode_char == "?"
                     all_colors.map { |c| space + c }
                   else
                     [space + next_barcode_char]
                   end

        next_set.each do |n|
          if valid_instruction?(barcode, n)
            return n
          end
        end

        next_gen += next_set
      end

      search_space = next_gen
    end

    raise "What?"
  end

  def valid_instruction?(barcode, instruction)
    instruction_i = 0

    barcode.split("").each do |barcode_char|
      instruction_char = instruction[instruction_i]

      if barcode_char != "?" && barcode_char != instruction_char
        return false
      end

      if instruction_i >= instruction.size - 1
        instruction_i = 0
      else
        instruction_i +=1 
      end
    end

    true
  end
end

class Day4Test < Minitest::Test
  def test_part1
    assert_equal 16, Day4.new("day4.example.txt").part1
  end

  def test_part2
  end
end

Solver.new(Day4).solve
