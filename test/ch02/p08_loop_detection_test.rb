# frozen_string_literal: true

require "test_helper"
require "ch02/p08_loop_detection"

# 2.8 Loop Detection
class Ch02P08LoopDetectionTest < Minitest::Test
  def subject(head)
    CTCI::LoopDetection.loop_start(head)
  end

  # Builds a chain of +length+ nodes, wiring the tail back to +at+.
  def looped(length, at)
    nodes = (1..length).map { |value| CTCI::Node.new(value) }
    nodes.each_cons(2) { |node, following| node.next = following }
    nodes.last.next = nodes[at] unless at.nil?
    [nodes.first, nodes]
  end

  def test_finds_the_node_the_tail_points_back_to
    head, nodes = looped(10, 3)
    assert_same nodes[3], subject(head)
  end

  def test_a_list_that_is_entirely_a_cycle
    head, nodes = looped(5, 0)
    assert_same nodes[0], subject(head)
  end

  def test_a_single_node_pointing_at_itself
    head, nodes = looped(1, 0)
    assert_same nodes[0], subject(head)
  end

  def test_the_tail_looping_to_itself
    head, nodes = looped(4, 3)
    assert_same nodes[3], subject(head)
  end

  def test_no_cycle
    head, = looped(6, nil)
    assert_nil subject(head)
  end

  def test_short_lists_without_a_cycle
    assert_nil subject(nil)
    assert_nil subject(chain(1))
    assert_nil subject(chain(1, 2))
  end
end
