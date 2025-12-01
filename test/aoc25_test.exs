defmodule Aoc25Test do
  use ExUnit.Case

  describe "D1" do
    test "dial" do
      assert Aoc25.D1.dial(11, "R", 8) == 19
      assert Aoc25.D1.dial(0, "L", 1) == 99
      assert Aoc25.D1.dial(99, "R", 1) == 0
      assert Aoc25.D1.dial(19, "L", 19) == 0

      assert Aoc25.D1.dial(99, "R", 2) == 1
      assert Aoc25.D1.dial(0, "L", 2) == 98

      assert Aoc25.D1.dial(50, "R", 50) == 0
      assert Aoc25.D1.dial(50, "L", 50) == 0

      assert Aoc25.D1.dial(50, "R", 1) == 51
      assert Aoc25.D1.dial(50, "L", 1) == 49

      assert Aoc25.D1.dial(0, "R", 100) == 0
      assert Aoc25.D1.dial(0, "R", 101) == 1

      assert Aoc25.D1.dial(0, "L", 100) == 0
      assert Aoc25.D1.dial(0, "L", 101) == 99

      assert Aoc25.D1.dial(0, "R", 200) == 0

      IO.puts("D1: #{Aoc25.D1.solve()}")
    end
  end
end
