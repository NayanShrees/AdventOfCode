module Day1Spec (spec) where

import Day1 (partOne, partTwo)
import Test.Hspec

part1ExampleInput :: String
part1ExampleInput = unlines ["1abc2", "pqr3stu8vwx", "a1b2c3d4e5f", "treb7uchet"]

part2ExampleInput :: String
part2ExampleInput =
    unlines
        [ "two1nine",
          "eightwothree",
          "abcone2threexyz",
          "xtwone3four",
          "4nineeightseven2",
          "zoneight234",
          "7pqrstsixteen"
        ]

spec :: Spec
spec = describe "Day 1" $ do
    it "solves part 1 with example input" $ do
        partOne part1ExampleInput `shouldBe` "142"

    it "solves part 1" $ do
        input <- readFile "input/day_1.txt"
        partOne input `shouldBe` "54573"

    it "solves part 2 with example input" $ do
        partTwo part2ExampleInput `shouldBe` "281"

    it "solves part 2" $ do
        input <- readFile "input/day_1.txt"
        partTwo input `shouldBe` "54591"
