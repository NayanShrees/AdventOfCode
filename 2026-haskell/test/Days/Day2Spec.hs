{-# LANGUAGE MultilineStrings #-}

module Days.Day2Spec (spec) where

import Test.Hspec

import Days.Day2 (part1, part2)

obbvb :: String
obbvb = "obbvb"

roygbv :: String
roygbv = "roygbv"

vbgyor :: String
vbgyor = "vbgyor"

vvvvvv :: String
vvvvvv = "vvvvvv"

rybryb :: String
rybryb = "rybryb"

vrvbvg :: String
vrvbvg = "vrvbvg"

groovyyoyo :: String
groovyyoyo = "groovyyoyo"

roygbvroygbvroygbv :: String
roygbvroygbvroygbv = "roygbvroygbvroygbv"

spec :: Spec
spec = describe "Day 2" $ do
    input <- runIO (readFile "input/day_2.txt")

    it "solves part 1 example with example input obbvb" $ do
        part1 obbvb `shouldBe` "16"

    it "solves part 1 example with example input roygbv" $ do
        part1 roygbv `shouldBe` "11"

    it "solves part 1 example with example input vbgyor" $ do
        part1 vbgyor `shouldBe` "30"

    it "solves part 1 example with example input vvvvvv" $ do
        part1 vvvvvv `shouldBe` "35"

    it "solves part 1" $ do
        part1 input `shouldBe` "3559"

    it "solves part 2 example with example input rybryb" $ do
        part2 rybryb `shouldBe` "32"

    it "solves part 2 example with example input vrvbvg" $ do
        part2 vrvbvg `shouldBe` "33"

    it "solves part 2 example with example input groovyyoyo" $ do
        part2 groovyyoyo `shouldBe` "55"

    it "solves part 2 example with example input roygbvroygbvroygbv" $ do
        part2 roygbvroygbvroygbv `shouldBe` "103"

    it "solves part 2" $ do
        part2 input `shouldBe` "5833"
