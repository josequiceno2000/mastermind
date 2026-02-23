require_relative 'constants'
require_relative 'player'
require_relative 'board'
require_relative 'solution'

class Game
  include ColorCodes

  TITLE = <<~Text.freeze
    ▄▄▄      ▄▄▄   ▄▄▄▄    ▄▄▄▄▄▄▄ ▄▄▄▄▄▄▄▄▄  ▄▄▄▄▄▄▄ ▄▄▄▄▄▄▄   ▄▄▄      ▄▄▄ ▄▄▄▄▄ ▄▄▄    ▄▄▄ ▄▄▄▄▄▄   
    ████▄  ▄████ ▄██▀▀██▄ █████▀▀▀ ▀▀▀███▀▀▀ ███▀▀▀▀▀ ███▀▀███▄ ████▄  ▄████  ███  ████▄  ███ ███▀▀██▄ 
    ███▀████▀███ ███  ███  ▀████▄     ███    ███▄▄    ███▄▄███▀ ███▀████▀███  ███  ███▀██▄███ ███  ███ 
    ███  ▀▀  ███ ███▀▀███    ▀████    ███    ███      ███▀▀██▄  ███  ▀▀  ███  ███  ███  ▀████ ███  ███ 
    ███      ███ ███  ███ ███████▀    ███    ▀███████ ███  ▀███ ███      ███ ▄███▄ ███    ███ ██████▀          
  Text


  
  def initialize
    @player = Player.new("Gerald")
    @board = Board.new
    @solution = Solution.new
    
    puts "\n#{MAGENTA}#{TITLE}#{RESET}\n"
  end
end

game = Game.new