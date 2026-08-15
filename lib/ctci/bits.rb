# frozen_string_literal: true

module CTCI
  # Ruby's Integer is arbitrary precision: nothing overflows, >> sign-extends
  # forever, and there is no >>> operator. Chapter 5 assumes none of that, so
  # these helpers put the book's 32-bit machine back.
  module Bits
    WORD = 32
    MASK = 0xFFFFFFFF

    module_function

    # The low 32 bits, as an unsigned value.
    def mask32(value)
      value & MASK
    end

    # Java's >>>. Shifts in zeros, always.
    def ushr(value, count)
      raise ArgumentError, "negative shift: #{count}" if count.negative?
      return 0 if count >= WORD

      mask32(value) >> count
    end

    # Java's >>. Shifts in copies of bit 31.
    def sshr(value, count)
      raise ArgumentError, "negative shift: #{count}" if count.negative?

      signed(value) >> [count, WORD].min
    end

    def shl(value, count)
      raise ArgumentError, "negative shift: #{count}" if count.negative?
      return 0 if count >= WORD

      mask32(value << count)
    end

    # Read the low 32 bits as two's complement, so 0xFFFFFFFF is -1.
    def signed(value)
      low = mask32(value)
      low.nobits?(1 << (WORD - 1)) ? low : low - (1 << WORD)
    end

    # The inverse: -1 becomes 4294967295.
    def unsigned(value)
      mask32(value)
    end

    def bit?(value, index)
      mask32(value).allbits?(1 << index)
    end

    def set_bit(value, index)
      mask32(value | (1 << index))
    end

    def clear_bit(value, index)
      mask32(value & ~(1 << index))
    end

    def update_bit(value, index, bit)
      bit_set = bit == 1 || bit == true
      bit_set ? set_bit(value, index) : clear_bit(value, index)
    end

    # Clears bits [WORD - 1, index], keeping everything below index.
    def clear_bits_msb_through(value, index)
      mask32(value) & ((1 << index) - 1)
    end

    # Clears bits [index, 0], keeping everything above index.
    def clear_bits_through_lsb(value, index)
      mask32(value) & mask32(-1 << (index + 1))
    end

    def count_ones(value)
      mask32(value).digits(2).count(1)
    end

    def to_bin(value, width = WORD)
      mask32(value).to_s(2).rjust(width, "0")
    end

    # 0b1010_1010 style, for staring at in irb.
    def inspect_bits(value, width = WORD)
      to_bin(value, width).scan(/.{1,4}/).join("_").prepend("0b")
    end
  end
end
