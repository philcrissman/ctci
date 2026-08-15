# frozen_string_literal: true

$LOAD_PATH.unshift(File.expand_path("../lib", __dir__))
$LOAD_PATH.unshift(File.expand_path("../solutions", __dir__))
$LOAD_PATH.unshift(File.expand_path(__dir__))

require "minitest/autorun"
require "ctci"

# A stub raises NotImplementedError and minitest reports it as an error. That
# is deliberate: an unwritten problem is red, not skipped, and `rake test`
# across the whole repo is meant to look like work outstanding. Use
# `rake focus[4.5]` during a sitting.
module TestHelpers
  def linked(*values)
    CTCI::LinkedList.new(values.flatten)
  end

  def chain(*values)
    CTCI::Node.chain(values.flatten)
  end

  def tree(*values)
    CTCI::TreeNode.build(values.flatten)
  end

  def bst(*values)
    CTCI::TreeNode.bst(values.flatten)
  end
end

class Minitest::Test
  include TestHelpers
end
