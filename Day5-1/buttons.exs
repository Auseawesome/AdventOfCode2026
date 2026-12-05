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
        "bksp" -> Buttons.bksp()
        "oct" -> Buttons.oct()
        "/" <> digit -> Buttons.divide(Integer.parse(digit) |> elem(0))
        "*" <> digit -> Buttons.mult(Integer.parse(digit) |> elem(0))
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

defmodule Combinations do
  def getPairings(as, bs) do
    Enum.concat(Enum.map(as, fn a -> Enum.map(bs, fn b -> {a, b} end) end))
  end

  def getPairs(ins) do
    getPairings(ins, ins)
  end

  def getTriples(ins) do
    Enum.map(getPairings(ins, getPairs(ins)), fn nested ->
      {
        nested |> elem(0),
        nested |> elem(1) |> elem(0),
        nested |> elem(1) |> elem(1)
      }
    end)
  end
end

operators = Enum.map(String.split(File.read!("data.txt")), &({&1, ButtonParsing.cleanAndParse(&1)}))
tripleResults = Enum.map(Combinations.getTriples(operators), fn opTriple ->
  {{str1, op1}, {str2, op2}, {str3, op3}} = opTriple
  {
    str1 <> str2 <> str3,
    0 |> op1.() |> op2.() |> op3.(),
  }
end)
pairResults = Enum.map(Combinations.getPairs(operators), fn opPair ->
  {{str1, op1}, {str2, op2}} = opPair
  {
    str1 <> str2,
    0 |> op1.() |> op2.(),
  }
end)
singleResults = Enum.map(operators, fn opAndStr ->
  {str1, op1} = opAndStr
  {
    str1,
    0 |> op1.(),
  }
end)

allResults = (tripleResults ++ pairResults ++ singleResults)

distinctResults = List.foldl(allResults, %{}, &(Map.put(&2, &1 |> elem(1), "#{&1 |> elem(1)}: #{&1 |> elem(0)}")))

Enum.map(Map.values(distinctResults), &(IO.puts(&1)))
IO.puts("")
IO.puts(Enum.sum(Map.keys(distinctResults)))
