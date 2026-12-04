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

partial def fitBarcodes (stream : IO.FS.Stream) (i : Nat) : IO Nat := do
  let bar := (<- stream.getLine).dropEndWhile Char.isWhitespace
  if bar.isEmpty then
    return i
  else
    let new := tryFitBarcode 1 bar.copy.toList
    fitBarcodes stream (i + new)

def main : IO Unit := do
  let result <- fitBarcodes (<- IO.getStdin) 0
  IO.println result
