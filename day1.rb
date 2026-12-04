def solve(day, part)
  klass = Object.const_get("Day#{day}")
  answer = klass.new.public_send(:"part#{part}")
  puts "Day #{day}, part #{part} answer: #{answer}"
end

class Day1
  def part1
    crate_ids
      .group_by { |x| x }
      .map { |id, occ| [id, occ.count] }
      .sort_by { |_id, count| count }
      .last(3)
      .map { |id, _count| id }
      .reduce(:*)
  end

  def part2
    crate_ids
      .group_by { |x| x }
      .map { |id, occ| [id, occ.count] }
      .sort_by { |_id, count| count }
      .first(3)
      .map { |id, _count| id }
      .reduce(:*)
  end

  private

  def crate_ids
    input.split("\n").map(&:to_i)
  end

  def input
    File.read("./day1.txt")
  end
end

solve(1, 1)
solve(1, 2)
