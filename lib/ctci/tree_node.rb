# frozen_string_literal: true

module CTCI
  # Binary tree node. Parent pointers exist because a couple of chapter 4
  # questions hand you one; nothing requires you to maintain them.
  class TreeNode
    attr_accessor :value, :left, :right, :parent

    def initialize(value = nil, left = nil, right = nil)
      @value = value
      self.left = left
      self.right = right
    end

    # Positional level order: the node at index i takes its children from
    # 2i + 1 and 2i + 2, so nil holds a slot open rather than closing it.
    #
    #   TreeNode.build([5, 3, 8, nil, 4])   # 3 has only a right child
    def self.build(values)
      nodes = values.map { |value| value.nil? ? nil : new(value) }
      nodes.each_with_index do |node, index|
        next if node.nil?

        node.left = nodes[(2 * index) + 1]
        node.right = nodes[(2 * index) + 2]
      end
      nodes.first
    end

    # Ordinary BST insert. Setup for the questions, never the answer to one.
    def self.bst(values)
      root = nil
      values.each do |value|
        if root.nil?
          root = new(value)
        else
          root.bst_insert(value)
        end
      end
      root
    end

    # Equal values go left, which is the convention 4.5 is graded against:
    # left <= current < right.
    def bst_insert(value)
      if value <= @value
        left ? left.bst_insert(value) : self.left = TreeNode.new(value)
      else
        right ? right.bst_insert(value) : self.right = TreeNode.new(value)
      end
      self
    end

    def left=(node)
      @left = node
      node.parent = self if node
      node
    end

    def right=(node)
      @right = node
      node.parent = self if node
      node
    end

    def leaf?
      left.nil? && right.nil?
    end

    def in_order(&block)
      return enum_for(:in_order).to_a unless block_given?

      left&.in_order(&block)
      yield self
      right&.in_order(&block)
    end

    def pre_order(&block)
      return enum_for(:pre_order).to_a unless block_given?

      yield self
      left&.pre_order(&block)
      right&.pre_order(&block)
    end

    def post_order(&block)
      return enum_for(:post_order).to_a unless block_given?

      left&.post_order(&block)
      right&.post_order(&block)
      yield self
    end

    def level_order
      return enum_for(:level_order).to_a unless block_given?

      queue = [self]
      until queue.empty?
        node = queue.shift
        yield node
        queue << node.left if node.left
        queue << node.right if node.right
      end
    end

    def values
      in_order.map(&:value)
    end

    def height
      1 + [left&.height || 0, right&.height || 0].max
    end

    def size
      1 + (left&.size || 0) + (right&.size || 0)
    end

    def inspect
      "#<TreeNode #{value.inspect}>"
    end
  end

  # n-ary, for the tree half of chapter 4 that is really a graph.
  class NaryNode
    attr_accessor :value, :children

    def initialize(value = nil, children = [])
      @value = value
      @children = children
    end

    def <<(child)
      children << child
      self
    end

    def each(&block)
      return enum_for(:each) unless block_given?

      yield self
      children.each { |child| child.each(&block) }
    end

    def inspect
      "#<NaryNode #{value.inspect} (#{children.size} children)>"
    end
  end
end
