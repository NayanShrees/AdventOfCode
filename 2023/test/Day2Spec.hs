module Day2Spec (spec) where

import Day2 (partOne, partTwo)
import Test.Hspec

exampleInput :: String
exampleInput =
    unlines
        [ "Game 1: 3 blue, 4 red; 1 red, 2 green, 6 blue; 2 green",
          "Game 2: 1 blue, 2 green; 3 green, 4 blue, 1 red; 1 green, 1 blue",
          "Game 3: 8 green, 6 blue, 20 red; 5 blue, 4 red, 13 green; 5 green, 1 red",
          "Game 4: 1 green, 3 red, 6 blue; 3 green, 6 red; 3 green, 15 blue, 14 red",
          "Game 5: 6 red, 1 blue, 3 green; 2 blue, 1 red, 2 green"
        ]

spec :: Spec
spec = describe "Day 2" $ do
    it "solves part 1 with example input" $ do
        partOne exampleInput `shouldBe` "8"

    it "solves part 1" $ do
        input <- readFile "input/day_2.txt"
        partOne input `shouldBe` "2204"

    it "solves part 2 with example input" $ do
        partTwo exampleInput `shouldBe` "2286"

    it "solves part 2" $ do
        input <- readFile "input/day_2.txt"
        partTwo input `shouldBe` "71036"
