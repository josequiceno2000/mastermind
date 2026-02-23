require_relative 'constants'
require_relative 'peg'

class Solution
  include ColorCodes

  attr_accessor :sequence, :colors
  
  def initialize
    @colors = [
      BROWN, GREEN, YELLOW,
      BLUE, MAGENTA, PINK
    ]
    @sequence = Array.new(4) { Peg.new("#{@colors.sample}") }
  end

  def to_s
    @sequence
  end

  def inspect
    @sequence
  end
end


