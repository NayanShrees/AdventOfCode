{-# LANGUAGE MultilineStrings #-}

module Days.Day1Spec (spec) where

import Test.Hspec

import Days.Day1 (part1, part2)

part1ExampleInput :: String
part1ExampleInput =
    """
    1abc2
    pqr3stu8vwx
    a1b2c3d4e5f
    treb7uchet
    """

part2ExampleInput :: String
part2ExampleInput =
    """
    two1nine
    eightwothree
    abcone2threexyz
    xtwone3four
    4nineeightseven2
    zoneight234
    7pqrstsixteen
    """

spec :: Spec
spec = describe "Day 1" $ do
    it "solves part 1 with example input" $ do
        part1 part1ExampleInput `shouldBe` "142"

    it "solves part 1" $ do
        input <- readFile "input/day_1.txt"
        part1 input `shouldBe` "54573"

    it "solves part 2 with example input" $ do
        part2 part2ExampleInput `shouldBe` "281"

    it "solves part 2" $ do
        input <- readFile "input/day_1.txt"
        part2 input `shouldBe` "54591"
