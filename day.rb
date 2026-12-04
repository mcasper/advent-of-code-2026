class Day
  def initialize(input_path)
    @input_path = input_path
  end

  private

  def input
    @_input ||= File.read(@input_path).strip
  end
end
