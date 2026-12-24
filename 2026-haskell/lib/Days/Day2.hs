module Days.Day2 (solution, part1, part2) where

import AoC (Solution (..))
import Data.List (elemIndex)

solution :: Solution
solution = Solution part1 part2

part1 :: String -> String
part1 = countTravelDistance

part2 :: String -> String
part2 instructions =
    countTravelDistance (rearrangeInstructionsForMaxDistance instructions waypoints)

waypoints :: String
waypoints = "roygbv"

countTravelDistance :: String -> String
countTravelDistance instructions = show $ fst $ foldl step (0, 0) instructions
  where
    waypointsLength = length waypoints

    step (!acc, !prev) instruction =
        case elemIndex instruction waypoints of
            Nothing -> (acc, prev)
            Just pos ->
                let distance
                        | pos > prev = pos - prev
                        | pos < prev = (waypointsLength - prev) + pos
                        | otherwise = waypointsLength
                    !newAcc = acc + distance
                 in (newAcc, pos)

rearrangeInstructionsForMaxDistance :: String -> String -> String
rearrangeInstructionsForMaxDistance _ [] = ""
rearrangeInstructionsForMaxDistance instruction (x : xs) = concatMap (\c -> filter (== c) instruction) (x : reverse xs)
