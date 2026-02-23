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
    @round = 1

    display_title
    set_player_name
    show_instructions
    pp @solution
    play_game if ready_to_play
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

  def ready_to_play
    print "\n|| ARE YOU READY TO PLAY? ||\n>> "
    user_response = gets.chomp.to_s.downcase
    user_response == 'n' ? false : true
  end

  def play_game
    puts "\e[H\e[2J"
    display_title
    display_board
    user_guess = get_user_guess
    pp check_guess(user_guess)
    
    
  end

  def get_user_guess
    puts "|| Make your guess #{YELLOW}[ROUND #{@round} // 12]#{RESET} ||"
    print 'Possible colors are: ||'
    @solution.colors.each { |color| print " #{color} ||"}
    print "\n>> "
    user_guess = gets.chomp.upcase.split(" ")
    pp user_guess
  end

  def display_board
    @board.display
    puts ""
  end

  def check_guess(guess)
    pp @solution
    pp guess
    @solution == guess
  end
  
end

game = Game.new