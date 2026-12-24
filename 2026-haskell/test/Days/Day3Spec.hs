{-# LANGUAGE MultilineStrings #-}

module Days.Day3Spec (spec) where

import Test.Hspec

import Days.Day3 (part1, part2)

oneSquareExampleOne :: String
oneSquareExampleOne =
    """
    #...#
    .....
    .....
    .....
    #...#
    """

oneSquareExampleTwo :: String
oneSquareExampleTwo =
    """
    .#..#
    .....
    .....
    .#..#
    .....
    """

oneSquareExampleThree :: String
oneSquareExampleThree =
    """
    .....
    .....
    .##..
    .##..
    .....
    """

oneSquareExampleFour :: String
oneSquareExampleFour =
    """
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    """

twoSquareExampleOne :: String
twoSquareExampleOne =
    """
    #..#
    .##.
    .##.
    #..#
    """

twoSquareExampleTwo :: String
twoSquareExampleTwo =
    """
    #...#
    .....
    ..#.#
    .....
    #.#.#
    """

twoSquareExampleThree :: String
twoSquareExampleThree =
    """
    #...#..
    .......
    ..#...#
    .......
    #...#..
    .......
    ..#...#
    """

twoSquareExampleFour :: String
twoSquareExampleFour =
    """
    .##..
    .##.#
    .....
    #.##.
    ..##.
    """

fiveSquareExample :: String
fiveSquareExample =
    """
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    """

thirtySquareExample :: String
thirtySquareExample =
    """
    #####
    #####
    #####
    #####
    #####
    """

spec :: Spec
spec = describe "Day 3" $ do
    input <- runIO (readFile "input/day_3.txt")

    it "solves part 1 example with one square example one" $ do
        part1 oneSquareExampleOne
