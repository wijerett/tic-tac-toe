# frozen_string_literal: true

require_relative 'crosses'
require_relative 'noughts'
require_relative 'game'
require 'pry-byebug'

# building game board
class Table
  attr_reader :table_data, :lines

  def initialize
    @table_data = Array.new(3) { Array.new(3, nil) }

    @lines = []

    (0..2).each { |i| @lines << [[i, 0], [i, 1], [i, 2]] }

    (0..2).each { |i| @lines << [[0, i], [1, i], [2, i]] }

    @lines << [[0, 0], [1, 1], [2, 2]]
    @lines << [[0, 2], [1, 1], [2, 0]]
  end

  def set_cell(row, col, value)
    return false unless @table_data[row][col].nil?

    @table_data[row][col] = value
    true
  end

  def display
    puts '  0   1   2'

    @table_data.each_with_index do |row, i|
      row_str = row.map { |cell| cell || '-' }.join(' | ')
      puts "#{i} #{row_str}"
      puts ' ---+---+---' unless i == @table_data.size - 1
    end
  end
end
