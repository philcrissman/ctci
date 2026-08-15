# frozen_string_literal: true

require "test_helper"

class TestTrie < Minitest::Test
  def test_words_and_prefixes_are_different_questions
    trie = CTCI::Trie.new(%w[cat cats])
    assert trie.word?("cat")
    assert trie.word?("cats")
    refute trie.word?("ca")
    assert trie.prefix?("ca")
    refute trie.prefix?("dog")
  end

  def test_size_counts_distinct_words
    trie = CTCI::Trie.new(%w[a a b])
    assert_equal 2, trie.size
    refute_predicate trie, :empty?
  end

  def test_empty_trie
    trie = CTCI::Trie.new
    assert_predicate trie, :empty?
    refute trie.word?("anything")
    assert trie.prefix?("")
  end

  def test_with_prefix_collects_descendants
    trie = CTCI::Trie.new(%w[car cart cast dog])
    assert_equal %w[car cart cast], trie.with_prefix("ca").sort
    assert_equal %w[car cart cast dog], trie.to_a.sort
    assert_equal [], trie.with_prefix("z")
  end

  def test_empty_string_is_a_word_if_inserted
    trie = CTCI::Trie.new([""])
    assert trie.word?("")
    assert_equal 1, trie.size
  end
end
