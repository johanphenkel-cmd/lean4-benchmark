import Lean4Benchmark

def qsortIO (arr: Array Nat) : IO (Array Nat) := do
 return arr.qsort


def main : IO Unit := do
IO.println "ourQuicksort"
benchmarkSuite quicksortIO 600000 10
IO.println "\nqsort"
benchmarkSuite qsortIO 600000 10

/-
  IO.println "Starting benchmark...\n\n\n\n\n"

  IO.println "heapsort"

  IO.println "\n  SHUFFLED RANGE"

  IO.println "  lt"
  runBenchmark (myHeapSortIO (· < ·)) 400000 50 Array.range

  IO.println "  le"
  runBenchmark (myHeapSortIO (· ≤ ·)) 400000 50 Array.range

  IO.println "\n  SAME VALUE"

  IO.println "  lt"
  runBenchmark (myHeapSortIO (· < ·)) 400000 50 (Array.replicate · 42)

  IO.println "  le"
  runBenchmark (myHeapSortIO (· ≤ ·)) 400000 50 (Array.replicate · 42)


  IO.println "\n\nmergesort"

  IO.println "\n  SHUFFLED RANGE"

  IO.println "  lt"
  runBenchmark (myMergeSortIO (· < ·)) 400000 50 Array.range

  IO.println "  le"
  runBenchmark (myMergeSortIO (· ≤ ·)) 400000 50 Array.range

  IO.println "\n  SAME VALUE"

  IO.println "  lt"
  runBenchmark (myMergeSortIO (· < ·)) 400000 50 (Array.replicate · 42)

  IO.println "  le"
  runBenchmark (myMergeSortIO (· ≤ ·)) 400000 50 (Array.replicate · 42)-/


--Next ideas: asc/desc range; organise a bit more neatly (just one benchmark suite with algorithm as argument)
