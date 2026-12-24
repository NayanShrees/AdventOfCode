{-# LANGUAGE MultilineStrings #-}

module Days.Day2Spec (spec) where

import Test.Hspec

import Days.Day2 (part1, part2)

exampleInput :: String
exampleInput =
    """
    Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green
    Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue
    Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red
    Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red
    Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green
    """

spec :: Spec
spec = describe "Day 1" $ do
    it "solves part 1 with example input" $ do
        part1 exampleInput `shouldBe` "8"

    it "solves part 1" $ do
        input <- readFile "input/day_1.txt"
        part1 input `shouldBe` "2204"

    it "solves part 2 with example input" $ do
        part2 exampleInput `shouldBe` "2286"

    it "solves part 2" $ do
        input <- readFile "input/day_1.txt"
        part2 input `shouldBe` "7103"
