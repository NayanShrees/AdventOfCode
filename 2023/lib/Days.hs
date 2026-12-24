module Days (solutions) where

import AoC (Solution)
import Days.Day1 qualified as Day1
import Days.Day2 qualified as Day2

solutions :: [(Int, Solution)]
solutions =
    [ (1, Day1.solution),
      (2, Day2.solution)
    ]
