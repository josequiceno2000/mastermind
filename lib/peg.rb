require_relative 'constants'

class Peg
  include ColorCodes

  attr_accessor :color

  def initialize(color_name)
    @color = color_name
    @shape = '•'
  end

  def to_s
    color_code = ColorCodes.const_get(@color_name) rescue RequestSet
    "#{color_code}#{@shape}#{RESET}"
  rescue
    ""
  end

  def inspect
    "#{@color}#{@shape}#{RESET}"
  end
end