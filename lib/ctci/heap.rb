# frozen_string_literal: true

module CTCI
  # The thing Ruby's stdlib does not have and roughly six of these problems
  # want. Binary heap over a flat array.
  #
  #   Heap.min                      # 1, 2, 3, ...
  #   Heap.max                      # ..., 3, 2, 1
  #   Heap.new { |a, b| a.size <=> b.size }
  #
  # The block is an ordering: it returns negative when +a+ should come out
  # first. Without one, natural order applies and the smallest comes out first.
  class Heap
    include Enumerable

    def self.min(items = [])
      new(items)
    end

    def self.max(items = [])
      new(items) { |a, b| b <=> a }
    end

    def initialize(items = [], &comparator)
      @comparator = comparator || ->(a, b) { a <=> b }
      @items = []
      items.each { |item| push(item) }
    end

    def push(item)
      @items << item
      sift_up(@items.size - 1)
      self
    end
    alias << push

    def pop
      return nil if empty?

      top = @items.first
      last = @items.pop
      unless empty?
        @items[0] = last
        sift_down(0)
      end
      top
    end

    def peek
      @items.first
    end

    # Push and pop in one pass, which is the shape most streaming problems
    # actually want.
    def push_pop(item)
      return item if empty? || compare(item, peek) <= 0

      top = @items[0]
      @items[0] = item
      sift_down(0)
      top
    end

    def size
      @items.size
    end
    alias length size

    def empty?
      @items.empty?
    end

    # Destructive: drains the heap in order.
    def each
      return enum_for(:each) unless block_given?

      yield pop until empty?
      self
    end

    def to_a
      @items.dup
    end

    def inspect
      "#<#{self.class} size=#{size} peek=#{peek.inspect}>"
    end

    private

    def compare(a, b)
      @comparator.call(a, b)
    end

    def sift_up(index)
      while index.positive?
        parent = (index - 1) / 2
        break if compare(@items[parent], @items[index]) <= 0

        swap(parent, index)
        index = parent
      end
    end

    def sift_down(index)
      last = @items.size - 1

      loop do
        left = (2 * index) + 1
        right = left + 1
        break if left > last

        child = left
        child = right if right <= last && compare(@items[right], @items[left]).negative?
        break if compare(@items[index], @items[child]) <= 0

        swap(index, child)
        index = child
      end
    end

    def swap(a, b)
      @items[a], @items[b] = @items[b], @items[a]
    end
  end
end
