import Std
import Lean4Heapsort.Basic
import Lean4Mergesort.Basic
import Lean4Quicksort.V2

@[noinline]
def myMergeSortIO [Inhabited α] (le : α → α → Bool) (xs : Array α) : IO (Array α) := do
  return myMergeSort2 xs le

@[noinline]
def myHeapSortIO [Inhabited α] (lt : α → α → Bool) (xs : Array α) : IO (Array α) := do
  return myHeapSort xs lt

@[noinline]
def quicksortIO [Ord α] (xs : Array α) : IO (Array α) := do
  return quicksort2 xs

private def shuffleIt {α : Type u} (xs : Array α) (gen : StdGen) : Array α :=
  go xs gen 0
where
  go (xs : Array α) (gen : StdGen) (i : Nat) : Array α :=
    if _ : i < xs.size - 1 then
      let (j, gen) := randNat gen i (xs.size - 1)
      let xs := xs.swapIfInBounds i j
      go xs gen (i + 1)
    else
      xs

def runBenchmark (algorithm : Array Nat → IO (Array Nat)) (n runs : Nat) (arrgen : Nat → Array Nat) (shuffle : Bool) : IO Unit := do
  let mut arr := arrgen n
  discard <| algorithm arr --warmup
  IO.println s!"  Doing {runs} runs on {n} elements:"
  IO.print "  "
  let mut results : Array Nat := Array.emptyWithCapacity runs
  for _ in 0...runs do
    if shuffle then
      let seed := UInt64.toNat (ByteArray.toUInt64LE! (← IO.getRandomBytes 8))
      let gen := mkStdGen seed
      arr := shuffleIt arr gen

    let before ← Std.Time.Timestamp.now
    discard <| algorithm arr
    let duration ← before.since
    IO.print s!"{duration.toMilliseconds}ms "
    results := results.push duration.toMilliseconds.toInt.toNat

  IO.println s!"\n  Average: {results.sum / runs}ms (w/o first run: {(results.sum - results[0]!) / (runs - 1)}ms)"
  return ()


def benchmarkSuite (algorithm : Array Nat → IO (Array Nat)) (n runs : Nat) : IO Unit := do
  IO.println "Starting benchmark...\n\n\n\n\n"

  IO.println "\n  SHUFFLED RANGE"
  runBenchmark algorithm n runs (Array.range ·) true
  IO.println "\n  ASC Range"
  runBenchmark algorithm n runs (Array.range ·) false
  IO.println "\n  DSC Range"
  runBenchmark algorithm n runs (fun x => (Array.range x).reverse) false
  IO.println "\n  SAME VALUE"
  runBenchmark algorithm n runs (Array.replicate · 42) true
