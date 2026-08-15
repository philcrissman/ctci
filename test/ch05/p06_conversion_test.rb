# frozen_string_literal: true

require "test_helper"
require "ch05/p06_conversion"

# 5.6 Conversion
class Ch05P06ConversionTest < Minitest::Test
  def subject(a, b)
    CTCI::Conversion.bits_to_convert(a, b)
  end

  def test_the_canonical_example
    assert_equal 2, subject(29, 15)
  end

  def test_a_number_needs_no_bits_to_become_itself
    assert_equal 0, subject(0, 0)
    assert_equal 0, subject(-1, -1)
    assert_equal 0, subject(1234, 1234)
  end

  def test_adjacent_powers_of_two
    assert_equal 2, subject(1, 2)
    assert_equal 2, subject(4, 8)
  end

  # Negatives are two's complement in 32 bits, so -1 is all ones and every
  # bit has to move.
  def test_negatives_are_thirty_two_bit
    assert_equal 32, subject(0, -1)
    assert_equal 32, subject(-1, 0)
    assert_equal 31, subject(1, -1)
  end

  def test_order_does_not_matter
    assert_equal subject(1234, 5678), subject(5678, 1234)
  end
end
