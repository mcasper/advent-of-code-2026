def solve(day, part)
  klass = Object.const_get("Day#{day}")
  answer = klass.new.public_send(:"part#{part}")
  puts "Day #{day}, part #{part} answer: #{answer}"
end

class Day2
  COLOR_ORDER = [
    "r",
    "o",
    "y",
    "g",
    "b",
    "v"
  ].freeze

  def part1
    total_distance = 0
    current_pos = 0

    instructions.each do |instruction|
      next_pos, distance = travel(current_pos, instruction)
      total_distance += distance
      current_pos = next_pos
    end

    total_distance
  end

  def part2
    total_distance = 0
    current_pos = 0

    optimize_instructions(instructions).each do |instruction|
      next_pos, distance = travel(current_pos, instruction)
      total_distance += distance
      current_pos = next_pos
    end

    total_distance
  end

  private

  def optimize_instructions(original_instructions)
    current_color = "r"
    counts = original_instructions.tally
    instructions = Array.new(counts.fetch("r")) { "r" }
    counts.delete("r")

    while !counts.empty?
      next_best_color = priority_list(current_color).find { |color| counts.key?(color) }
      instructions += Array.new(counts.fetch(next_best_color)) { next_best_color }
      current_color = next_best_color
      counts.delete(current_color)
    end

    instructions
  end

  def priority_list(color)
    color_i = COLOR_ORDER.index(color)
    (COLOR_ORDER[color_i...] + COLOR_ORDER[...color_i]).reverse
  end

  def travel(current_pos, instruction)
    instruction_index = COLOR_ORDER.index(instruction)

    if current_pos == instruction_index
      [instruction_index, COLOR_ORDER.size]
    elsif current_pos > instruction_index
      [instruction_index, COLOR_ORDER.size - current_pos + instruction_index]
    else
      [instruction_index, instruction_index - current_pos]
    end
  end

  def instructions
    input.split("")
  end

  def input
    File.read("./day2.txt").strip
  end
end

solve(2, 1)
solve(2, 2)
