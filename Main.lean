import Lean4Benchmark

def main : IO Unit := do
benchmarkSuite quicksortIO 400000 5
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
