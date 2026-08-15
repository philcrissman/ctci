# frozen_string_literal: true

require "test_helper"
require "ch01/p02_check_permutation"

# 1.2 Check Permutation
class Ch01P02CheckPermutationTest < Minitest::Test
  def subject(a, b)
    CTCI::CheckPermutation.permutation?(a, b)
  end

  def test_a_rearrangement_is_a_permutation
    assert subject("abc", "cab")
    assert subject("aabbcc", "abcabc")
  end

  def test_same_characters_in_different_counts_is_not
    refute subject("aab", "abb")
  end

  def test_different_lengths_are_never_permutations
    refute subject("abc", "ab")
    refute subject("", "a")
  end

  def test_case_and_whitespace_count
    refute subject("Abc", "abc")
    refute subject("ab c", "abc")
  end

  def test_a_string_is_a_permutation_of_itself
    assert subject("", "")
    assert subject("a", "a")
    assert subject("racecar", "racecar")
  end
end
