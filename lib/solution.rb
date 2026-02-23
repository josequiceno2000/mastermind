require_relative 'constants'
require_relative 'peg'

class Solution
  include ColorCodes

  attr_accessor :sequence, :color_names
  
  def initialize
    @color_names = ["RED", "GREEN", "YELLOW", "BLUE", "MAGENTA", "CYAN"]
    @sequence = Array.new(4) { @color_names.sample }
  end

  def sequence_pegs
    @sequence.map { |color| Peg.new(color) }
  end

  def to_s
    @sequence
  end

  def inspect
    @sequence
  end
end


