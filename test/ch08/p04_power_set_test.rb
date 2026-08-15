# frozen_string_literal: true

require "test_helper"
require "ch08/p04_power_set"

# 8.4 Power Set
class Ch08P04PowerSetTest < Minitest::Test
  def subject(array)
    CTCI::PowerSet.subsets(array)
  end

  # Order is not specified, within a subset or between them.
  def normalise(subsets)
    subsets.map(&:sort).sort
  end

  def test_three_elements
    assert_equal normalise([[], [1], [2], [3], [1, 2], [1, 3], [2, 3], [1, 2, 3]]),
                 normalise(subject([1, 2, 3]))
  end

  def test_the_empty_set_has_one_subset
    assert_equal [[]], subject([])
  end

  def test_one_element
    assert_equal normalise([[], [:a]]), normalise(subject([:a]))
  end

  def test_size_is_two_to_the_n
    (0..10).each do |n|
      assert_equal 2**n, subject((1..n).to_a).size, "n=#{n}"
    end
  end

  def test_subsets_are_distinct
    subsets = subject([1, 2, 3, 4])
    assert_equal subsets.size, normalise(subsets).uniq.size
  end

  def test_the_input_is_left_alone
    input = [1, 2, 3]
    subject(input)
    assert_equal [1, 2, 3], input
  end
end
