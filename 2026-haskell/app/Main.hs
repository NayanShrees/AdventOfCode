module Main (main) where

import Data.Maybe (fromMaybe)
import System.Environment (getArgs)
import System.Exit (die)
import Text.Read (readMaybe)

import AoC (inputFile, runDay)
import Days (solutions)

main :: IO ()
main =
    getArgs >>= \case
        [] -> mapM_ run solutions
        [day] -> runOne day Nothing
        [day, file] -> runOne day (Just file)
        _ -> usage
  where
    run (day, solution) = runDay day solution (inputFile day)

runOne :: String -> Maybe FilePath -> IO ()
runOne arg file = do
    day <- maybe usage pure (readMaybe arg)
    solution <-
        maybe (die ("Day " <> show day <> " isn't solved yet.")) pure $
            lookup day solutions
    runDay day solution (fromMaybe (inputFile day) file)

usage :: IO a
usage = die "usage: aoc [DAY] [INPUT_FILE]"
