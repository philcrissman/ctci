# frozen_string_literal: true

require "test_helper"
require "ch04/p02_minimal_tree"

# 4.2 Minimal Tree
class Ch04P02MinimalTreeTest < Minitest::Test
  def subject(array)
    CTCI::MinimalTree.build(array)
  end

  def minimal_height(count)
    Math.log2(count + 1).ceil
  end

  def test_it_holds_every_element_in_order
    values = (1..7).to_a
    assert_equal values, subject(values).values
  end

  def test_height_is_minimal_for_a_full_tree
    (1..31).each do |count|
      root = subject((1..count).to_a)
      assert_equal minimal_height(count), root.height, "n=#{count}"
    end
  end

  def test_it_is_a_search_tree
    root = subject((1..15).to_a)
    root.in_order do |node|
      assert_operator node.left.value, :<, node.value if node.left
      assert_operator node.right.value, :>, node.value if node.right
    end
  end

  def test_single_element
    root = subject([42])
    assert_equal 42, root.value
    assert_predicate root, :leaf?
  end

  def test_empty_array
    assert_nil subject([])
  end

  def test_negative_and_sparse_values
    values = [-100, -3, 0, 7, 900]
    assert_equal values, subject(values).values
  end
end
