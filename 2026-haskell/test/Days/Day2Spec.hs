{-# LANGUAGE MultilineStrings #-}

module Days.Day2Spec (spec) where

import Test.Hspec

import Days.Day2 (part1, part2)

exampleInput :: String
exampleInput =
    """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

spec :: Spec
spec = describe "Day 2" $ do
    input <- runIO (readFile "input/day_1.txt")

    it "solves part 1 example with example input" $ do
        part1 exampleInput `shouldBe` "186276"

    it "solves part 1" $ do
        part1 input `shouldBe` "228101132"

    it "solves part 2 example with example input" $ do
        part2 exampleInput `shouldBe` "193050"

    it "solves part 2" $ do
        part2 input `shouldBe` "82294380"
