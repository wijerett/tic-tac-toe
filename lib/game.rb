# frozen_string_literal: true

require_relative 'crosses'
require_relative 'noughts'
require_relative 'game_board'
require 'pry-byebug'

# building game
class Game
  # running the game
  def initialize
    @table = Table.new
    @current_player = 'X'
  end

  def switch_player
    @current_player = @current_player == 'X' ? 'O' : 'X'
  end

  def check_winner
    @table.lines.each do |line|
      cells = line.map { |row, col| @table.table_data[row][col] }
      next if cells.any?(&:nil?)
      return cells.first if cells.uniq.size == 1
    end
    nil
  end

  def draw?
    @table.table_data.flatten.none?(&:nil?)
  end

  def play
    puts 'Welcome to Tic Tac Toe!'
    loop do
      @table.display
      puts "Player #{@current_player} enter your move:"
      row, col = gets.chomp.split.map(&:to_i)

      unless @table.set_cell(row, col, @current_player)
        puts 'Invalid move, try again.'
        next
      end

      if (winner = check_winner)
        @table.display
        puts "#{winner} wins!"
        break
      elsif draw?
        @table.display
        puts "It's a draw!"
        break
      end

      switch_player
    end
  end
end
