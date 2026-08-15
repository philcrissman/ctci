# frozen_string_literal: true

require "test_helper"

class TestHeap < Minitest::Test
  def test_min_heap_drains_in_ascending_order
    heap = CTCI::Heap.min([5, 3, 9, 1, 4, 1])
    assert_equal [1, 1, 3, 4, 5, 9], drain(heap)
  end

  def test_max_heap_drains_in_descending_order
    heap = CTCI::Heap.max([5, 3, 9, 1, 4])
    assert_equal [9, 5, 4, 3, 1], drain(heap)
  end

  def test_custom_comparator
    heap = CTCI::Heap.new(%w[ccc a bb]) { |a, b| a.length <=> b.length }
    assert_equal %w[a bb ccc], drain(heap)
  end

  def test_peek_does_not_remove
    heap = CTCI::Heap.min([4, 2])
    assert_equal 2, heap.peek
    assert_equal 2, heap.size
  end

  def test_pop_on_empty_is_nil
    assert_nil CTCI::Heap.min.pop
    assert_predicate CTCI::Heap.min, :empty?
  end

  def test_push_returns_self_and_chains
    heap = CTCI::Heap.min
    heap << 3 << 1 << 2
    assert_equal [1, 2, 3], drain(heap)
  end

  def test_push_pop_keeps_size_and_returns_the_smaller
    heap = CTCI::Heap.min([2, 4, 6])
    assert_equal 1, heap.push_pop(1)
    assert_equal 3, heap.size
    assert_equal 2, heap.push_pop(5)
    assert_equal [4, 5, 6], drain(heap)
  end

  def test_survives_a_shuffled_run
    values = (1..200).to_a.shuffle
    assert_equal values.sort, drain(CTCI::Heap.min(values))
  end

  def test_each_is_destructive_and_ordered
    heap = CTCI::Heap.min([3, 1, 2])
    seen = []
    heap.each { |value| seen << value }
    assert_equal [1, 2, 3], seen
    assert_predicate heap, :empty?
  end

  private

  def drain(heap)
    [].tap { |out| out << heap.pop until heap.empty? }
  end
end
