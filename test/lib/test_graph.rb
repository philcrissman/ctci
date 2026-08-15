# frozen_string_literal: true

require "test_helper"

class TestGraph < Minitest::Test
  def test_directed_edges_go_one_way
    graph = CTCI::Graph.new
    graph.add_edge(:a, :b)
    assert_equal [:b], graph.neighbors(:a)
    assert_equal [], graph.neighbors(:b)
    assert_equal %i[a b], graph.nodes
  end

  def test_undirected_edges_go_both_ways
    graph = CTCI::Graph.new(directed: false)
    graph.add_edge(:a, :b)
    assert_equal [:b], graph.neighbors(:a)
    assert_equal [:a], graph.neighbors(:b)
  end

  def test_duplicate_edges_are_ignored
    graph = CTCI::Graph.new
    graph.add_edge(:a, :b)
    graph.add_edge(:a, :b)
    assert_equal [[:a, :b]], graph.edges
  end

  def test_isolated_nodes_survive_from_edges
    graph = CTCI::Graph.from_edges([%i[a b]], nodes: %i[a b c])
    assert_equal %i[a b c], graph.nodes
    assert_equal [], graph.neighbors(:c)
  end

  def test_in_degree
    graph = CTCI::Graph.from_edges([%i[a c], %i[b c]])
    assert_equal 2, graph.in_degree(:c)
    assert_equal 0, graph.in_degree(:a)
  end

  def test_traversals_visit_each_node_once
    graph = CTCI::Graph.from_edges([%i[a b], %i[a c], %i[b d], %i[c d], %i[d a]])
    assert_equal %i[a b c d], graph.breadth_first(:a)
    assert_equal %i[a b d c], graph.depth_first(:a)
  end

  def test_neighbors_of_an_unknown_node
    assert_equal [], CTCI::Graph.new.neighbors(:nowhere)
  end
end
