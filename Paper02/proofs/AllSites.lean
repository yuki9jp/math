import SpiderFinite
open SpiderFinite

def main (args : List String) : IO Unit := do
  let mut count := 0
  let mut checked := 0
  for file in args do
    for row in (← IO.FS.lines file) do
      if row.isEmpty then continue
      let parts := row.splitOn ":"
      let legs := ((parts[0]!).splitOn " ").map String.toNat!
      let codes := ((parts[1]!).splitOn " ").map String.toNat!
      if codes.length != legs.sum+1 then throw (IO.userError "wrong length")
      if !(sites legs).all (fun i => decide (gracefulAt legs i (decode legs (codes.getD i 0)))) then
        throw (IO.userError s!"failed: {legs}")
      count := count+1
      checked := checked+(sites legs).length
      if count % 500 == 0 then IO.println s!"{count} {checked}"
  IO.println s!"Passed evaluation: {count} {checked}"
  if count != 14170 || checked != 464892 then throw (IO.userError "missing data")
