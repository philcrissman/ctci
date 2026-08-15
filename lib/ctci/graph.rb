# frozen_string_literal: true

module CTCI
  # Adjacency list over arbitrary node labels. Directed by default, because
  # the chapter 4 graph questions are.
  class Graph
    attr_reader :adjacency

    def initialize(directed: true)
      @directed = directed
      @adjacency = {}
    end

    def self.from_edges(edges, nodes: [], directed: true)
      graph = new(directed: directed)
      nodes.each { |node| graph.add_node(node) }
      edges.each { |from, to| graph.add_edge(from, to) }
      graph
    end

    def directed?
      @directed
    end

    def add_node(node)
      @adjacency[node] ||= []
      self
    end

    def add_edge(from, to)
      add_node(from)
      add_node(to)
      @adjacency[from] << to unless @adjacency[from].include?(to)
      @adjacency[to] << from if !directed? && !@adjacency[to].include?(from)
      self
    end

    def neighbors(node)
      @adjacency.fetch(node, [])
    end

    def nodes
      @adjacency.keys
    end

    def edges
      @adjacency.flat_map { |from, tos| tos.map { |to| [from, to] } }
    end

    def in_degree(node)
      @adjacency.count { |_from, tos| tos.include?(node) }
    end

    def depth_first(start)
      return enum_for(:depth_first, start).to_a unless block_given?

      seen = {}
      stack = [start]
      until stack.empty?
        node = stack.pop
        next if seen[node]

        seen[node] = true
        yield node
        neighbors(node).reverse_each { |next_node| stack << next_node unless seen[next_node] }
      end
    end

    def breadth_first(start)
      return enum_for(:breadth_first, start).to_a unless block_given?

      seen = { start => true }
      queue = [start]
      until queue.empty?
        node = queue.shift
        yield node
        neighbors(node).each do |next_node|
          next if seen[next_node]

          seen[next_node] = true
          queue << next_node
        end
      end
    end

    def inspect
      "#<Graph #{directed? ? 'directed' : 'undirected'} nodes=#{nodes.size} edges=#{edges.size}>"
    end
  end
end
