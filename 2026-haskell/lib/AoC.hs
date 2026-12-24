module AoC (Solution (..), inputFile, runDay) where

import Text.Printf (printf)

data Solution where
    Solution ::
        (Show a, Show b) =>
        (String -> a) ->
        (String -> b) ->
        Solution

inputFile :: Int -> FilePath
inputFile = printf "input/day_%d.txt"

runDay :: Int -> Solution -> FilePath -> IO ()
runDay day (Solution part1 part2) file = do
    input <- readFile file
    printf "Day %d\n" day
    printf " Part 1: %s\n" (show (part1 input))
    printf " Part 2: %s\n" (show (part2 input))
