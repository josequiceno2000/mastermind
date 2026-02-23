require_relative 'constants'

class Peg
  include ColorCodes

  attr_accessor :color

  def initialize(color)
    @color = color
    @shape = '•'
  end

  def to_s
    "#{@color}#{@shape}#{RESET}"
  end

  def inspect
    "#{@color}#{@shape}#{RESET}"
  end
end