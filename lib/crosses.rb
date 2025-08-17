# frozen_string_literal: true

require_relative 'game'
require_relative 'noughts'
require_relative 'game_board'
require 'pry-byebug'

# X symbol
class Crosses
  def initialize
    puts @table = Array.new(3) { Array.new(3) }
  end

  def self.playerX
    'X'
  end
end
