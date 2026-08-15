# frozen_string_literal: true

require "test_helper"
require "ch02/p01_remove_dups"

# 2.1 Remove Dups
#
# Both the buffered version and the follow-up run against the same cases.
class Ch02P01RemoveDupsTest < Minitest::Test
  %i[remove_dups! remove_dups_no_buffer!].each do |method|
    define_method(:"test_#{method}_keeps_the_first_occurrence") do
      list = linked(1, 2, 3, 2, 1, 4)
      CTCI::RemoveDups.public_send(method, list)
      assert_equal [1, 2, 3, 4], list.to_a
    end

    define_method(:"test_#{method}_collapses_a_run") do
      list = linked(7, 7, 7, 7)
      CTCI::RemoveDups.public_send(method, list)
      assert_equal [7], list.to_a
    end

    define_method(:"test_#{method}_leaves_a_unique_list_alone") do
      list = linked(1, 2, 3)
      CTCI::RemoveDups.public_send(method, list)
      assert_equal [1, 2, 3], list.to_a
    end

    define_method(:"test_#{method}_handles_the_empty_list") do
      list = linked
      CTCI::RemoveDups.public_send(method, list)
      assert_equal [], list.to_a
    end

    define_method(:"test_#{method}_returns_the_list") do
      list = linked(1, 1)
      assert_same list, CTCI::RemoveDups.public_send(method, list)
    end

    define_method(:"test_#{method}_removes_a_duplicated_tail") do
      list = linked(1, 2, 2)
      CTCI::RemoveDups.public_send(method, list)
      assert_equal [1, 2], list.to_a
      assert_nil list.head.next.next
    end
  end
end
