module Main (main) where

import Data.Maybe (fromMaybe)
import System.Environment (getArgs)
import System.Exit (die)
import Text.Printf (printf)
import Text.Read (readMaybe)

import AoC (Solution (..))
import qualified Day1

solutions :: [(Int, Solution)]
solutions = [(1, Day1.solution)]

main :: IO ()
main = do
    (day, file) <-
        getArgs >>= \case
            [d] -> pure (d, Nothing)
            [d, f] -> pure (d, Just f)
            _ -> die "usage: aoc [DAY] [INPUT_FILE]"
    n <- maybe (die ("Not a day number: " <> day)) pure (readMaybe day)
    sol <- maybe (die (printf "Day %d not solved yet" n)) pure (lookup n solutions)
    input <- readFile (fromMaybe (printf "input/day_%d.txt" n) file)
    putStrLn ("Part 1: " <> part1 sol input)
    putStrLn ("Part 2: " <> part2 sol input)
