import Lean4Benchmark

def main : IO Unit := do
  IO.println "WARMUP heapsort"
  runBenchmark (myHeapSortIO (· < ·)) 400000 10 (Array.replicate · 42)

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


  IO.println "\n\nWARMUP mergesort"
  runBenchmark (myMergeSortIO (· < ·)) 400000 10 (Array.replicate · 42)

  IO.println "\n  SHUFFLED RANGE"

  IO.println "  lt"
  runBenchmark (myMergeSortIO (· < ·)) 400000 50 Array.range

  IO.println "  le"
  runBenchmark (myMergeSortIO (· ≤ ·)) 400000 50 Array.range

  IO.println "\n  SAME VALUE"

  IO.println "  lt"
  runBenchmark (myMergeSortIO (· < ·)) 400000 50 (Array.replicate · 42)

  IO.println "  le"
  runBenchmark (myMergeSortIO (· ≤ ·)) 400000 50 (Array.replicate · 42)
