require_relative 'constants'
require_relative 'player'
require_relative 'board'
require_relative 'solution'

class Game
  include ColorCodes

  TITLE = <<~Text.freeze 
    #{MAGENTA}
    ▄▄▄      ▄▄▄   ▄▄▄▄    ▄▄▄▄▄▄▄ ▄▄▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄ ▄▄▄▄▄▄▄   ▄▄▄      ▄▄▄ ▄▄▄▄▄ ▄▄▄    ▄▄▄ ▄▄▄▄▄▄   
    ████▄  ▄████ ▄██▀▀██▄ █████▀▀▀ ▀▀▀███▀▀▀ ███▀▀▀▀▀ ███▀▀███▄ ████▄  ▄████  ███  ████▄  ███ ███▀▀██▄ 
    ███▀████▀███ ███  ███  ▀████▄     ███    ███▄▄    ███▄▄███▀ ███▀████▀███  ███  ███▀██▄███ ███  ███ 
    ███  ▀▀  ███ ███▀▀███    ▀████    ███    ███      ███▀▀██▄  ███  ▀▀  ███  ███  ███  ▀████ ███  ███ 
    ███      ███ ███  ███ ███████▀    ███    ▀███████ ███  ▀███ ███      ███ ▄███▄ ███    ███ ██████▀    
    #{RESET}      
  Text
 
  def initialize
    @solution = Solution.new
    @board = Board.new(@solution)
    @player = Player.new

    display_title
    set_player_name
    show_instructions
  end

  def display_title
    puts TITLE
  end

  def set_player_name
    print "Enter your name:\n>> "
    @player.name = gets.chomp
  end

  def show_instructions
    puts "\e[H\e[2J"
    puts TITLE
    puts "\n#{MAGENTA}#{@player.name.upcase}#{RESET}, you and I will play a game of Mastermind."
    puts ""
    puts 'The goal of Mastermind is to guess a secret code of colored pegs.'
    puts "I have created a hidden code using 4 colored pegs. You will try to guess the code in 12 attempts. \nAfter each guess, I will tell you if any of the guessed pegs are the right color or in the right position.\n"
    puts ""
    puts "  • If you solve the code before you run out of guesses, #{GREEN}YOU WIN#{RESET}."
    puts "  • If you run out of guesses, #{RED}I WIN#{RESET}."
  end
end

game = Game.new