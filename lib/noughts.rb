# frozen_string_literal: true

require_relative 'crosses'
require_relative 'game'
require_relative 'game_board'
require 'pry-byebug'

# O symbol
class Noughts
  def initialize
    puts @table = Array.new(3) { Array.new(3) }
  end

  def self.player_o
    'O'
  end
end
