# frozen_string_literal: true

require "test_helper"
require "ch10/p03_search_rotated"

# 10.3 Search in Rotated Array
class Ch10P03SearchRotatedTest < Minitest::Test
  ROTATED = [15, 16, 19, 20, 25, 1, 3, 4, 5, 7, 10, 14].freeze

  def subject(array, target)
    CTCI::SearchRotated.search(array, target)
  end

  def test_finds_a_value_after_the_pivot
    assert_equal 8, subject(ROTATED, 5)
  end

  def test_finds_a_value_before_the_pivot
    assert_equal 0, subject(ROTATED, 15)
    assert_equal 4, subject(ROTATED, 25)
  end

  def test_finds_every_element
    ROTATED.each_with_index do |value, index|
      assert_equal index, subject(ROTATED, value), "looking for #{value}"
    end
  end

  def test_missing_values
    assert_nil subject(ROTATED, 2)
    assert_nil subject(ROTATED, 100)
    assert_nil subject(ROTATED, -1)
  end

  def test_an_unrotated_array_still_works
    array = (1..10).to_a
    assert_equal 6, subject(array, 7)
    assert_nil subject(array, 11)
  end

  def test_tiny_arrays
    assert_nil subject([], 1)
    assert_equal 0, subject([1], 1)
    assert_nil subject([1], 2)
    assert_equal 1, subject([2, 1], 1)
  end

  def test_every_rotation_of_the_same_array
    base = (1..9).to_a
    base.size.times do |offset|
      rotated = base.rotate(offset)
      base.each do |value|
        assert_equal rotated.index(value), subject(rotated, value),
                     "offset #{offset}, looking for #{value}"
      end
    end
  end
end
