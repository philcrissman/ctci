# frozen_string_literal: true

module CTCI
  # Prefix tree. Terminal nodes are marked rather than using a sentinel
  # character, so a word can be a prefix of another word.
  class Trie
    Node = Struct.new(:children, :terminal) do
      def initialize(children = {}, terminal = false)
        super
      end
    end

    include Enumerable

    attr_reader :root

    def initialize(words = [])
      @root = Node.new
      @size = 0
      words.each { |word| insert(word) }
    end

    def insert(word)
      node = @root
      each_key(word) { |key| node = (node.children[key] ||= Node.new) }
      unless node.terminal
        node.terminal = true
        @size += 1
      end
      self
    end
    alias << insert

    def word?(word)
      node = find(word)
      !node.nil? && node.terminal
    end
    alias include? word?

    def prefix?(prefix)
      !find(prefix).nil?
    end

    # Every word under a prefix, in sorted-ish (insertion of keys) order.
    def with_prefix(prefix = "")
      node = find(prefix)
      return [] if node.nil?

      collect(node, prefix.dup, [])
    end

    def each(&block)
      return enum_for(:each) unless block_given?

      with_prefix.each(&block)
      self
    end

    def size
      @size
    end
    alias count size

    def empty?
      @size.zero?
    end

    def inspect
      "#<#{self.class} size=#{size}>"
    end

    private

    def each_key(word)
      word.each_char { |char| yield char }
    end

    def find(string)
      node = @root
      each_key(string) do |key|
        node = node.children[key]
        return nil if node.nil?
      end
      node
    end

    def collect(node, prefix, found)
      found << prefix.dup if node.terminal
      node.children.each do |key, child|
        collect(child, prefix + key, found)
      end
      found
    end
  end
end
