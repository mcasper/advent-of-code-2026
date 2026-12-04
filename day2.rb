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
  end

  private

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
