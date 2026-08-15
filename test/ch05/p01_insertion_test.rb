# frozen_string_literal: true

require "test_helper"
require "ch05/p01_insertion"

# 5.1 Insertion
class Ch05P01InsertionTest < Minitest::Test
  def subject(n, m, i, j)
    CTCI::Insertion.insert(n, m, i, j)
  end

  def test_the_canonical_example
    assert_equal 0b10001001100, subject(0b10000000000, 0b10011, 2, 6)
  end

  # The window must be cleared first. Or-ing M in leaves the old bits behind.
  def test_the_window_is_cleared_even_when_m_is_narrow
    assert_equal 0b11000011, subject(0b11111111, 0b0, 2, 5)
    assert_equal 0b11000111, subject(0b11111111, 0b1, 2, 5)
  end

  def test_a_single_bit_window
    assert_equal 0b101, subject(0b111, 0b0, 1, 1)
    assert_equal 0b111, subject(0b101, 0b1, 1, 1)
  end

  def test_writing_at_the_bottom
    assert_equal 0b1010, subject(0b1000, 0b10, 0, 1)
  end

  def test_writing_at_the_top_of_the_word
    assert_equal 0x80000000, subject(0, 1, 31, 31)
  end

  def test_zero_into_zero
    assert_equal 0, subject(0, 0, 0, 31)
  end
end
