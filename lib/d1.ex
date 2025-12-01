defmodule Aoc25.D1 do
  @dial_range 0..99

  def dial(start_pos, direction, rotation) do
    rotation = rem(rotation, Range.size(@dial_range))

    case direction do
      "R" when start_pos + rotation > @dial_range.last ->
        start_pos - (Range.size(@dial_range) - rotation)

      "L" when start_pos - rotation < @dial_range.first ->
        Range.size(@dial_range) - (rotation - start_pos)

      "R" ->
        start_pos + rotation

      "L" ->
        start_pos - rotation
    end
  end

  def solve do
    input = File.read!("d1.txt") |> String.trim() |> String.split("\n")

    {_, solution} =
      Enum.reduce(input, {50, 0}, fn <<direction::bytes-size(1), rotation::binary>>,
                                     {pos, counter} ->
        case dial(pos, direction, String.to_integer(rotation)) do
          0 ->
            {0, counter + 1}

          new_pos ->
            {new_pos, counter}
        end
      end)

    solution
  end
end
