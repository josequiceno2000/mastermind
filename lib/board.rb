require_relative 'peg'
require_relative 'solution'

class Board
  BOARD_LENGTH = 25
  BOARD_WIDTH = 18
  VERTICAL_DIVIDER = '┃'.freeze
  HORIZONTAL_DIVIDER = '━'.freeze
  PLACEHOLDER = '⬤' 

  attr_accessor :solution, :guesses 
  
  def initialize(solution)
    @solution = solution
    @guesses = Array.new(12) { Array.new(4) { " " } }
    @feedback = Array.new(12) { "" }
  end

  def update_board(guess_pegs, feedback_string, round)
    @guesses[round - 1] = guess_pegs
    @feedback[round - 1] = feedback_string
  end

  def display
    puts "\n" + HORIZONTAL_DIVIDER * BOARD_LENGTH 
    puts "#{VERTICAL_DIVIDER}  SECRET CODE HIDDEN  #{VERTICAL_DIVIDER}"
    puts HORIZONTAL_DIVIDER * BOARD_LENGTH

    @guesses.each_with_inde do |guess, i|
      print VERTICAL_DIVIDER
      guess.each { |peg| print " #{peg} "}
      print " #{VERTICAL_DIVIDER} #{@feedback[i]}\n"
    end
    puts HORIZONTAL_DIVIDER * BOARD_LENGTH  
  end

  def display_with_solution
    puts HORIZONTAL_DIVIDER * BOARD_LENGTH
    print VERTICAL_DIVIDER 
    @solution.to_s.each { |peg| print " " + peg.to_s + " #{VERTICAL_DIVIDER}"}
    puts "\n#{HORIZONTAL_DIVIDER * BOARD_LENGTH}\n#{HORIZONTAL_DIVIDER * BOARD_LENGTH}"
    @guesses.each do |guess|
      print VERTICAL_DIVIDER
      guess.each { |peg| print " " + peg.to_s + " #{VERTICAL_DIVIDER}"}
      puts "\n"
    end
    puts HORIZONTAL_DIVIDER * BOARD_LENGTH   
  end

  def update_board
    
  end

end

