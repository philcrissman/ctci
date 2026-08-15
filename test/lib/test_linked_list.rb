# frozen_string_literal: true

require "test_helper"

class TestLinkedList < Minitest::Test
  def test_builds_from_an_array_and_reads_back
    list = CTCI::LinkedList.new([1, 2, 3])
    assert_equal [1, 2, 3], list.to_a
    assert_equal 3, list.size
    assert_equal 1, list.head.value
    assert_equal 3, list.tail.value
  end

  def test_push_and_unshift
    list = CTCI::LinkedList.new
    assert_predicate list, :empty?
    list.push(2).push(3).unshift(1)
    assert_equal [1, 2, 3], list.to_a
  end

  def test_each_node_tolerates_the_current_node_being_detached
    list = CTCI::LinkedList.new([1, 2, 3])
    list.each_node { |node| node.next = nil if node.value == 2 }
    assert_equal [1, 2], list.to_a
  end

  def test_node_chain_stands_alone
    head = CTCI::Node.chain([1, 2, 3])
    assert_equal [1, 2, 3], head.to_a
    assert_equal 2, head.next.value
    assert_nil head.next.next.next
    assert_nil CTCI::Node.chain([])
  end

  def test_equality_is_by_value
    assert_equal CTCI::LinkedList.new([1, 2]), CTCI::LinkedList.new([1, 2])
    refute_equal CTCI::LinkedList.new([1, 2]), CTCI::LinkedList.new([2, 1])
  end

  def test_head_is_writable_for_solutions_that_return_a_new_chain
    list = CTCI::LinkedList.new([1, 2])
    list.head = CTCI::Node.chain([9])
    assert_equal [9], list.to_a
  end

  def test_enumerable_comes_along
    list = CTCI::LinkedList.new([1, 2, 3])
    assert_equal [2, 4, 6], list.map { |value| value * 2 }
    assert_equal 6, list.sum
    assert_includes list, 2
  end
end
