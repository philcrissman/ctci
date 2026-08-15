# frozen_string_literal: true

require "test_helper"
require "ch03/p02_stack_min"

# 3.2 Stack Min
class Ch03P02StackMinTest < Minitest::Test
  def setup
    @stack = CTCI::StackMin.new
  end

  def push(*values)
    values.each { |value| @stack.push(value) }
    @stack
  end

  def test_it_is_a_stack_first
    push(1, 2, 3)
    assert_equal 3, @stack.peek
    assert_equal 3, @stack.pop
    assert_equal 2, @stack.pop
    assert_equal 1, @stack.pop
    assert_predicate @stack, :empty?
  end

  def test_min_tracks_the_current_contents
    push(5, 6, 3, 7)
    assert_equal 3, @stack.min
    @stack.pop
    assert_equal 3, @stack.min
    @stack.pop
    assert_equal 5, @stack.min
  end

  def test_duplicated_minimums_survive_one_pop
    push(2, 1, 1)
    assert_equal 1, @stack.min
    @stack.pop
    assert_equal 1, @stack.min
    @stack.pop
    assert_equal 2, @stack.min
  end

  def test_min_of_a_descending_stack
    push(5, 4, 3, 2, 1)
    assert_equal 1, @stack.min
    3.times { @stack.pop }
    assert_equal 4, @stack.min
  end

  def test_empty_stack_reports_nothing
    assert_predicate @stack, :empty?
    assert_nil @stack.min
    assert_nil @stack.pop
    assert_nil @stack.peek
  end

  def test_emptying_and_refilling
    push(3)
    @stack.pop
    push(9)
    assert_equal 9, @stack.min
  end
end
