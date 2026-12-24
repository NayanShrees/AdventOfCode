module Days.Day1 (solution, part1, part2) where

import Data.Bifunctor (first)
import Data.Char (digitToInt, isDigit)
import Data.List (find, isPrefixOf, tails)
import Data.Maybe (listToMaybe, mapMaybe)

import AoC (Solution (..))

solution :: Solution
solution = Solution part1 part2

part1 :: String -> String
part1 fileData = show (sum (mapMaybe getFirstAndLastDigit (lines fileData)))

part2 :: String -> String
part2 fileData = show (sum (mapMaybe getFirstAndLastNumber (lines fileData)))

numbersMap :: [(String, Int)]
numbersMap =
    [ ("one", 1),
      ("two", 2),
      ("three", 3),
      ("four", 4),
      ("five", 5),
      ("six", 6),
      ("seven", 7),
      ("eight", 8),
      ("nine", 9),
      ("1", 1),
      ("2", 2),
      ("3", 3),
      ("4", 4),
      ("5", 5),
      ("6", 6),
      ("7", 7),
      ("8", 8),
      ("9", 9)
    ]

firstOccurence :: [(String, Int)] -> String -> Maybe Int
firstOccurence wordMap target =
    listToMaybe $
        mapMaybe matchAt (tails target)
  where
    matchAt suffix = snd <$> find (\(word, _) -> word `isPrefixOf` suffix) wordMap

getFirstAndLastDigit :: String -> Maybe Int
getFirstAndLastDigit line = do
    firstDigit <- find isDigit line
    lastDigit <- find isDigit (reverse line)
    return (digitToInt firstDigit * 10 + digitToInt lastDigit)

getFirstAndLastNumber :: String -> Maybe Int
getFirstAndLastNumber line = do
    firstDigit <- firstOccurence numbersMap line
    lastDigit <- firstOccurence (map (first reverse) numbersMap) (reverse line)
    return (firstDigit * 10 + lastDigit)
