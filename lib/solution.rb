require_relative 'constants'
require_relative 'peg'

class Solution
  include ColorCodes

  attr_accessor :sequence, :colors
  
  def initialize
    @colors = [
      "#{CYAN}CYAN#{RESET}", "#{GREEN}GREEN#{RESET}", "#{YELLOW}YELLOW#{RESET}",
      "#{BLUE}BLUE#{RESET}", "#{MAGENTA}MAGENTA#{RESET}", "#{RED}RED#{RESET}"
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


