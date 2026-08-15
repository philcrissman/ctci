# frozen_string_literal: true

require "test_helper"

class TestBits < Minitest::Test
  B = CTCI::Bits

  def test_mask32_truncates
    assert_equal 0xFFFFFFFF, B.mask32(-1)
    assert_equal 1, B.mask32(0x1_0000_0001)
  end

  def test_ushr_shifts_in_zeros
    assert_equal 0x7FFFFFFF, B.ushr(-1, 1)
    assert_equal 1, B.ushr(-1, 31)
    assert_equal 0, B.ushr(-1, 32)
    assert_equal 2, B.ushr(8, 2)
  end

  def test_sshr_sign_extends
    assert_equal(-1, B.sshr(-1, 1))
    assert_equal(-2, B.sshr(-8, 2))
    assert_equal 2, B.sshr(8, 2)
  end

  def test_shl_drops_bits_off_the_top
    assert_equal 0xFFFFFFFE, B.shl(-1, 1)
    assert_equal 0, B.shl(1, 32)
    assert_equal 0x80000000, B.shl(1, 31)
  end

  def test_negative_shifts_are_rejected
    assert_raises(ArgumentError) { B.ushr(1, -1) }
    assert_raises(ArgumentError) { B.shl(1, -1) }
  end

  def test_signed_and_unsigned_round_trip
    assert_equal(-1, B.signed(0xFFFFFFFF))
    assert_equal 0xFFFFFFFF, B.unsigned(-1)
    assert_equal(-2_147_483_648, B.signed(0x80000000))
    assert_equal 2_147_483_647, B.signed(0x7FFFFFFF)
  end

  def test_single_bit_operations
    assert B.bit?(0b1000, 3)
    refute B.bit?(0b1000, 2)
    assert_equal 0b1100, B.set_bit(0b1000, 2)
    assert_equal 0b1000, B.clear_bit(0b1100, 2)
    assert_equal 0b1100, B.update_bit(0b1000, 2, 1)
    assert_equal 0b1000, B.update_bit(0b1100, 2, 0)
  end

  def test_clearing_ranges
    assert_equal 0b0011, B.clear_bits_msb_through(0b1111, 2)
    assert_equal 0b1000, B.clear_bits_through_lsb(0b1111, 2)
    assert_equal 0, B.clear_bits_through_lsb(-1, 31)
  end

  def test_count_ones_counts_the_low_word
    assert_equal 32, B.count_ones(-1)
    assert_equal 3, B.count_ones(0b1011)
    assert_equal 0, B.count_ones(0)
  end

  def test_to_bin_pads_to_width
    assert_equal "0" * 32, B.to_bin(0)
    assert_equal "1" * 32, B.to_bin(-1)
    assert_equal "1010", B.to_bin(0b1010, 4)
  end

  def test_inspect_bits_groups_nibbles
    assert_equal "0b0000_0000_0000_0000_0000_0000_0000_1010", B.inspect_bits(10)
  end
end
