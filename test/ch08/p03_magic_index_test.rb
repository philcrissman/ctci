# frozen_string_literal: true

require "test_helper"
require "ch08/p03_magic_index"

# 8.3 Magic Index
class Ch08P03MagicIndexTest < Minitest::Test
  # Several indices can be magic, so the assertion is on the property rather
  # than on one particular answer.
  def assert_magic(array, index)
    refute_nil index, "expected a magic index in #{array.inspect}"
    assert_equal index, array[index], "array[#{index}] is not #{index}"
  end

  def test_distinct_values
    array = [-40, -20, -1, 1, 2, 3, 5, 7, 9, 12, 13]
    assert_magic(array, CTCI::MagicIndex.find(array))
  end

  def test_distinct_values_with_no_magic_index
    assert_nil CTCI::MagicIndex.find([-10, -5, 1, 4, 9])
    assert_nil CTCI::MagicIndex.find([])
  end

  def test_the_ends
    assert_magic([0, 5, 9], CTCI::MagicIndex.find([0, 5, 9]))
    assert_magic([-2, -1, 2], CTCI::MagicIndex.find([-2, -1, 2]))
  end

  def test_duplicates
    array = [-10, -5, 2, 2, 2, 3, 4, 7, 9, 12, 13]
    assert_magic(array, CTCI::MagicIndex.find_with_duplicates(array))
  end

  # The plateau spans the answer, so neither half can be discarded on the
  # value at the midpoint alone.
  def test_duplicates_hiding_behind_a_plateau
    array = [-1, 0, 0, 0, 0, 5, 5, 5, 5, 9]
    assert_magic(array, CTCI::MagicIndex.find_with_duplicates(array))
  end

  def test_duplicates_with_no_magic_index
    assert_nil CTCI::MagicIndex.find_with_duplicates([-5, -5, -5, -5])
    assert_nil CTCI::MagicIndex.find_with_duplicates([1, 2, 3, 4, 5])
    assert_nil CTCI::MagicIndex.find_with_duplicates([])
  end
end
