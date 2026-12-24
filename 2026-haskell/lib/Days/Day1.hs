module Days.Day1 (solution, part1, part2) where

import AoC (Solution (..))
import Data.List (group, sort, sortOn)
import Data.Ord (Down (Down))

solution :: Solution
solution = Solution part1 part2

part1 :: String -> String
part1 input = sumNByPopularity Most input 3

part2 :: String -> String
part2 input = sumNByPopularity Least input 3

data Popularity = Most | Least

sumNByPopularity :: Popularity -> String -> Int -> String
sumNByPopularity popularity input n =
    show . product . map (read :: String -> Int) . take n $
        [x | (x : _) <- sortByPop . group . sort $ lines input]
  where
    sortByPop = case popularity of
        Most -> sortOn (Down . length)
        Least -> sortOn length
