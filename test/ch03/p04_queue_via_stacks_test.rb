# frozen_string_literal: true

require "test_helper"
require "ch03/p04_queue_via_stacks"

# 3.4 Queue via Stacks
class Ch03P04QueueViaStacksTest < Minitest::Test
  def setup
    @queue = CTCI::QueueViaStacks.new
  end

  def test_first_in_first_out
    [1, 2, 3].each { |value| @queue.add(value) }
    assert_equal 1, @queue.remove
    assert_equal 2, @queue.remove
    assert_equal 3, @queue.remove
  end

  def test_adds_interleaved_with_removes
    @queue.add(1)
    @queue.add(2)
    assert_equal 1, @queue.remove
    @queue.add(3)
    assert_equal 2, @queue.remove
    assert_equal 3, @queue.remove
    assert_predicate @queue, :empty?
  end

  def test_peek_does_not_remove
    @queue.add(:a)
    @queue.add(:b)
    assert_equal :a, @queue.peek
    assert_equal :a, @queue.peek
    assert_equal 2, @queue.size
  end

  def test_size_and_empty
    assert_predicate @queue, :empty?
    assert_equal 0, @queue.size
    @queue.add(1)
    refute_predicate @queue, :empty?
    assert_equal 1, @queue.size
    @queue.remove
    assert_predicate @queue, :empty?
  end

  def test_removing_from_an_empty_queue
    assert_nil @queue.remove
    assert_nil @queue.peek
  end

  def test_drains_and_refills_in_order
    (1..5).each { |value| @queue.add(value) }
    assert_equal [1, 2, 3], Array.new(3) { @queue.remove }
    (6..7).each { |value| @queue.add(value) }
    assert_equal [4, 5, 6, 7], Array.new(4) { @queue.remove }
  end
end
