# frozen_string_literal: true

module CTCI
  # Setup, not the problem. Most linked list questions are asked about a bare
  # node chain, so Node stands on its own and LinkedList is a convenience for
  # building and inspecting one in a test.
  class Node
    attr_accessor :value, :next

    def initialize(value = nil, next_node = nil)
      @value = value
      @next = next_node
    end

    def self.chain(values)
      head = nil
      values.reverse_each { |value| head = new(value, head) }
      head
    end

    # Walks the chain. Runs forever on a cycle, which is the point of 2.8.
    def to_a
      values = []
      node = self
      while node
        values << node.value
        node = node.next
      end
      values
    end

    def inspect
      "#<Node #{value.inspect}>"
    end
  end

  class LinkedList
    include Enumerable

    # head is writable: plenty of solutions return a fresh chain rather than
    # mutating the old one.
    attr_accessor :head

    def self.from_a(values)
      new(values)
    end

    def initialize(values = [])
      @head = nil
      values.each { |value| push(value) }
    end

    # No cached tail: solutions rewire nodes behind the list's back all the
    # time, and a stale pointer would be a bug in the setup rather than in the
    # answer, which is the worst kind of bug to spend a sitting on.
    def push(value)
      node = Node.new(value)
      if @head.nil?
        @head = node
      else
        tail.next = node
      end
      self
    end
    alias << push

    def unshift(value)
      @head = Node.new(value, @head)
      self
    end

    def each
      return enum_for(:each) unless block_given?

      node = @head
      while node
        yield node.value
        node = node.next
      end
      self
    end

    def each_node
      return enum_for(:each_node) unless block_given?

      node = @head
      while node
        following = node.next
        yield node
        node = following
      end
      self
    end

    def tail
      node = @head
      node = node.next while node&.next
      node
    end

    def size
      count
    end

    def empty?
      @head.nil?
    end

    def to_a
      each.to_a
    end

    def ==(other)
      other.is_a?(LinkedList) && to_a == other.to_a
    end

    def inspect
      "#<LinkedList #{to_a.join(' -> ')}>"
    end
  end
end
