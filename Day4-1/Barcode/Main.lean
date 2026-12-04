def canFitBarcode (a : Array Char) (i : Nat) : List Char -> Bool
  | [] => true
  | c :: cs =>
    if h : i >= a.size then
      false
    else
      let fits := (a[i] == · )
      let next := (i + 1) % a.size

      if c == '?' then
        canFitBarcode a next cs
      else if fits '?' then
        canFitBarcode (a.set i c) next cs
      else if fits c then
        canFitBarcode a next cs
      else
        false

partial def tryFitBarcode (i : Nat) : List Char -> Nat
  | [] => 0
  | bar =>
    let a := Array.replicate i '?'
    if canFitBarcode a 0 bar then
      i
    else
      tryFitBarcode (i + 1) bar

def fitBarcode : String -> Nat
  | "" => 0
  | bar => tryFitBarcode 1 bar.toList

def main : IO Unit := do
  let stdin <- IO.getStdin
  let bar := (<- stdin.getLine).dropEndWhile Char.isWhitespace
  IO.println (fitBarcode bar.copy)
