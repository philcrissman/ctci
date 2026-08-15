# frozen_string_literal: true

require "test_helper"
require "ch08/p01_triple_step"

# 8.1 Triple Step
class Ch08P01TripleStepTest < Minitest::Test
  def subject(n)
    CTCI::TripleStep.count_ways(n)
  end

  def test_the_small_cases
    assert_equal 1, subject(0)
    assert_equal 1, subject(1)
    assert_equal 2, subject(2)
    assert_equal 4, subject(3)
  end

  def test_the_sequence_continues
    assert_equal [7, 13, 24, 44, 81, 149, 274],
                 (4..10).map { |n| subject(n) }
  end

  def test_a_size_that_wants_memoisation
    assert_equal 121_415, subject(20)
  end

  def test_negative_steps_have_no_ways_up
    assert_equal 0, subject(-1)
  end
end
