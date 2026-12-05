defmodule Buttons do

  def bksp() do
    &(div &1, 10)
  end

  def append_num(digit) do
    &(&1 * 10 + digit)
  end

  def mult(digit) do
    &(&1 * digit)
  end

  def divide(digit) do
    &(div &1, digit)
  end

  def replace(from, to) do
    &(Integer.parse(String.replace(to_string(&1), to_string(from), to_string(to))) |> elem(0))
  end

  def oct() do
    &(Integer.parse(String.slice(inspect(&1, base: :octal), 2..-1//1)) |> elem(0))
  end

end

defmodule ButtonParsing do
  def cleanButton(button) do
    String.slice(button, 1..-2//1)
  end

  def parseButton(clean) do
    if String.length(clean) == 1 do
      Buttons.append_num(Integer.parse(clean) |> elem(0))
    else
      case clean do
        "/" <> digit -> Buttons.divide(digit)
        "*" <> digit -> Buttons.mult(digit)
        _ -> parseReplace(clean)
      end
    end
  end

  def parseReplace(clean) do
    from = Integer.parse(String.slice(clean, 0..1)) |> elem(0)
    to = Integer.parse(String.slice(clean, 3..4)) |> elem(0)
    Buttons.replace(from, to)
  end

  def cleanAndParse(button) do
    button
    |> ButtonParsing.cleanButton()
    |> ButtonParsing.parseButton()
  end
end

fileData = File.read!("data.txt")
operators = String.split(fileData)
append_nine = Buttons.append_num(9)
append_zero = Buttons.append_num(0)
replace_nine_one = Buttons.replace(9, 1)
IO.puts(("[1->6]" |> ButtonParsing.cleanAndParse()).(1))
