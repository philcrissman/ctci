# frozen_string_literal: true

require "test_helper"

class TestTreeNode < Minitest::Test
  def test_build_uses_positional_level_order
    root = CTCI::TreeNode.build([5, 3, 8, 1, 4])
    assert_equal 5, root.value
    assert_equal 3, root.left.value
    assert_equal 8, root.right.value
    assert_equal [1, 4], [root.left.left.value, root.left.right.value]
    assert_nil root.right.left
    assert_nil CTCI::TreeNode.build([])
  end

  def test_build_treats_nil_as_a_held_slot
    root = CTCI::TreeNode.build([5, 3, 8, nil, 4])
    assert_nil root.left.left
    assert_equal 4, root.left.right.value
  end

  def test_bst_insert_orders_by_value
    root = CTCI::TreeNode.bst([5, 3, 8, 1])
    assert_equal [1, 3, 5, 8], root.values
    assert_equal 1, root.left.left.value
  end

  def test_traversals
    root = CTCI::TreeNode.build([5, 3, 8, 1, 4])
    assert_equal [1, 3, 4, 5, 8], root.in_order.map(&:value)
    assert_equal [5, 3, 1, 4, 8], root.pre_order.map(&:value)
    assert_equal [1, 4, 3, 8, 5], root.post_order.map(&:value)
    assert_equal [5, 3, 8, 1, 4], root.level_order.map(&:value)
  end

  def test_height_and_size
    root = CTCI::TreeNode.build([5, 3, 8, 1])
    assert_equal 3, root.height
    assert_equal 4, root.size
    assert_equal 1, root.right.height
    assert_predicate root.right, :leaf?
  end

  def test_parent_is_wired_by_the_setters
    root = CTCI::TreeNode.build([5, 3, 8])
    assert_same root, root.left.parent
    assert_same root, root.right.parent
    assert_nil root.parent
  end

  def test_nary_node_walks_depth_first
    leaf = CTCI::NaryNode.new(:c)
    middle = CTCI::NaryNode.new(:b, [leaf])
    root = CTCI::NaryNode.new(:a, [middle])
    root << CTCI::NaryNode.new(:d)
    assert_equal %i[a b c d], root.each.map(&:value)
  end
end
