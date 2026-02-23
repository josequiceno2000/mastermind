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
    while @round <= 12
      puts "\e[H\e[2J"
      display_title
      display_board

      user_guess = get_user_guess

      guess_pegs = user_guess.map { |color| Peg.new(color) }

      feedback = check_guess(user_guess)
      @board.update_board(guess_pegs, feedback[:text], @round)

      if feedback[:win]
        puts "\e[H\e[2J"
        @board.display
        puts "\n#{GREEN}CONGRATULATIONS! You broke the code!#{RESET}"
        return
      end

      @round += 1
    end

    puts "\n#{RED}GAME OVER. You ran out of turns!#{RESET}" 
    puts "The code was: #{@solution.sequence.join(' ')}"
  end

  def get_user_guess
    loop do 
      puts "|| Make your guess #{YELLOW}[ROUND #{@round} // 12]#{RESET} ||"
      puts "Colors: #{CYAN}CYAN#{RESET}, #{GREEN}GREEN#{RESET}, #{YELLOW}YELLOW#{RESET}, #{BLUE}BLUE#{RESET}, #{MAGENTA}MAGENTA#{RESET}, #{RED}RED#{RESET}"
      print "Enter 4 colors separated by spaces:\n>> "
      input = gets.chomp.upcase.split

      return input if input.length == 4 && (input - ["RED", "GREEN", "YELLOW", "BLUE", "MAGENTA", "CYAN"]).empty?
      
      puts "#{RED}Invalid input. Please enter exactly 4 valid colors.#{RESET}"
    end
  end

  def display_board
    @board.display
    puts ""
  end

  def check_guess(guess)
    secret = @solution.sequence.dup
    working_guess = guess.dup
    exact_matches = 0
    color_matches = 0

    working_guess.each_with_index do |color, i|
      if color == secret[i]
        exact_matches += 1
        secret[i] = nil
        working_guess[i] = nil
      end
    end

    working_guess.compact.each do |color|
      if secret.include?(color)
        color_matches += 1
        secret[secret.index(color)] = nil
      end
    end

    feedback_text = "#{RED}● #{RESET}" * exact_matches + "#{WHITE}○ #{RESET}" * color_matches
    { win: exact_matches == 4, text: feedback_text}
  end
  
end

game = Game.new