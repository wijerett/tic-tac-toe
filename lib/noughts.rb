require_relative 'crosses'
require_relative 'game'
require_relative 'game_board'
require 'pry-byebug'

class Noughts
  def initialize
    puts @table = Array.new(3) { Array.new(3) }
  end

  def self.playerO
    'O'
  end

  def place_mark(row, col, mark)
    if valid_move?(row, col)
      @table[row][col] = mark
      true
    else
      false
    end
  end

  def valid_move?(row, col)
    row.between?(0, 2) && col.between?(0, 2) && @table[row][col].nil?
  end

end