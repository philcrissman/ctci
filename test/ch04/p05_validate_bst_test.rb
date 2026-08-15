# frozen_string_literal: true

require "test_helper"
require "ch04/p05_validate_bst"

# 4.5 Validate BST
#
# The book's convention: left <= current < right. Equal values live on the
# left, never on the right.
class Ch04P05ValidateBSTTest < Minitest::Test
  def subject(root)
    CTCI::ValidateBST.valid?(root)
  end

  def test_empty_and_single_node
    assert subject(nil)
    assert subject(tree(1))
  end

  def test_a_search_tree
    assert subject(CTCI::TreeNode.bst([8, 4, 12, 2, 6, 10, 14]))
    assert subject(tree(20, 10, 30))
  end

  def test_an_obviously_wrong_child
    refute subject(tree(20, 30, 40))
  end

  # 12 is greater than its parent 10 and less than the root's right child, but
  # it sits in the root's left subtree. Comparing each node only against its
  # immediate children calls this valid.
  def test_a_violation_only_visible_against_an_ancestor
    root = CTCI::TreeNode.new(20,
                              CTCI::TreeNode.new(10, nil, CTCI::TreeNode.new(25)),
                              CTCI::TreeNode.new(30))
    refute subject(root)
  end

  def test_the_same_trap_on_the_right
    root = CTCI::TreeNode.new(20,
                              CTCI::TreeNode.new(10),
                              CTCI::TreeNode.new(30, CTCI::TreeNode.new(5), nil))
    refute subject(root)
  end

  def test_duplicates_belong_on_the_left
    assert subject(tree(20, 20, 30))
    refute subject(tree(20, 10, 20))
  end

  def test_a_long_left_chain_is_still_valid
    assert subject(CTCI::TreeNode.bst([10, 9, 8, 7, 6]))
  end
end
