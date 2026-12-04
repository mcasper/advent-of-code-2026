class Solver
  def initialize(day_klass)
    @day_klass = day_klass
    @day_num = day_klass.to_s.gsub("Day", "").to_i
  end

  def solve
    part1_answer = @day_klass.new("day#{@day_num}.txt").public_send(:part1)
    puts "Day #{@day_num}, part 1 answer: #{part1_answer}"

    part2_answer = @day_klass.new("day#{@day_num}.txt").public_send(:part2)
    puts "Day #{@day_num}, part 2 answer: #{part2_answer}"
  end
end
