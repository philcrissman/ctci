# frozen_string_literal: true

require "test_helper"
require "ch01/p06_string_compression"

# 1.6 String Compression
class Ch01P06StringCompressionTest < Minitest::Test
  def subject(string)
    CTCI::StringCompression.compress(string)
  end

  def test_the_canonical_example
    assert_equal "a2b1c5a3", subject("aabcccccaaa")
  end

  def test_a_run_of_one_still_gets_its_count
    assert_equal "a4b1", subject("aaaab")
  end

  def test_the_original_comes_back_when_compression_does_not_help
    assert_equal "abc", subject("abc")
    assert_equal "aabb", subject("aabb")
  end

  def test_equal_length_is_not_smaller
    assert_equal "aa", subject("aa")
  end

  def test_runs_of_ten_or_more
    assert_equal "a12", subject("a" * 12)
  end

  def test_empty_string
    assert_equal "", subject("")
  end

  def test_the_input_is_left_alone
    input = +"aaabb"
    subject(input)
    assert_equal "aaabb", input
  end
end
