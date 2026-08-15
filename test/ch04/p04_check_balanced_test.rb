# frozen_string_literal: true

require "test_helper"
require "ch04/p04_check_balanced"

# 4.4 Check Balanced
#
# Balanced here is the book's definition: the two subtrees of any node differ
# in height by at most one.
class Ch04P04CheckBalancedTest < Minitest::Test
  def subject(root)
    CTCI::CheckBalanced.balanced?(root)
  end

  def test_empty_and_single_node_trees_are_balanced
    assert subject(nil)
    assert subject(tree(1))
  end

  def test_a_full_tree_is_balanced
    assert subject(tree(1, 2, 3, 4, 5, 6, 7))
  end

  def test_one_level_of_difference_is_allowed
    root = CTCI::TreeNode.new(1, CTCI::TreeNode.new(2), nil)
    assert subject(root)
  end

  def test_two_levels_of_difference_is_not
    root = CTCI::TreeNode.new(1, CTCI::TreeNode.new(2, CTCI::TreeNode.new(3)), nil)
    refute subject(root)
  end

  def test_a_degenerate_chain_is_not_balanced
    refute subject(CTCI::TreeNode.bst([1, 2, 3, 4, 5]))
  end

  # Both subtrees of the root are the same height, and one of them is not
  # balanced. Checking only the root's own heights passes this by mistake.
  def test_imbalance_hiding_below_a_balanced_root
    left = CTCI::TreeNode.new(2, CTCI::TreeNode.new(4, CTCI::TreeNode.new(8)), nil)
    right = CTCI::TreeNode.new(3, CTCI::TreeNode.new(5), CTCI::TreeNode.new(6))
    refute subject(CTCI::TreeNode.new(1, left, right))
  end
end
