# frozen_string_literal: true

require "test_helper"
require "ch10/p01_sorted_merge"

# 10.1 Sorted Merge
#
# a holds a_count real elements followed by enough empty slots for b. The
# merge happens in a, in place.
class Ch10P01SortedMergeTest < Minitest::Test
  def buffered(values, room)
    values + Array.new(room)
  end

  def subject(a, b, a_count)
    CTCI::SortedMerge.merge!(a, b, a_count)
  end

  def test_interleaved
    a = buffered([1, 3, 5], 3)
    subject(a, [2, 4, 6], 3)
    assert_equal [1, 2, 3, 4, 5, 6], a
  end

  def test_b_entirely_after_a
    a = buffered([1, 2, 3], 2)
    subject(a, [8, 9], 3)
    assert_equal [1, 2, 3, 8, 9], a
  end

  def test_b_entirely_before_a
    a = buffered([8, 9], 3)
    subject(a, [1, 2, 3], 2)
    assert_equal [1, 2, 3, 8, 9], a
  end

  def test_duplicates_across_both
    a = buffered([2, 2, 5], 3)
    subject(a, [2, 5, 5], 3)
    assert_equal [2, 2, 2, 5, 5, 5], a
  end

  def test_empty_inputs
    a = buffered([1, 2], 0)
    subject(a, [], 2)
    assert_equal [1, 2], a

    a = buffered([], 2)
    subject(a, [3, 4], 0)
    assert_equal [3, 4], a
  end

  def test_it_returns_a
    a = buffered([1], 1)
    assert_same a, subject(a, [2], 1)
  end

  def test_a_longer_run
    left = (1..50).step(2).to_a
    right = (2..50).step(2).to_a
    a = buffered(left, right.size)
    subject(a, right, left.size)
    assert_equal (1..50).to_a, a
  end
end
