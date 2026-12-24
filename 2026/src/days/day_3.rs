use crate::days::Day;
use std::collections::HashSet;

pub struct Day3;

fn calculate_squares(data: &str) -> u32 {
    // data.lines().for_each(|line| {
    // line.trim().chars()
    // });
    let mut set: HashSet<(usize, usize)> = HashSet::new();
    data.lines().enumerate().for_each(|(row, line)| {
        line.trim().chars().enumerate().for_each(|(col, char)| {
            if char == '#' {
                set.insert((row, col));
            }
        })
    });
    return 0;
}

impl Day for Day3 {
    const DAY: u8 = 3;

    fn part_1(data: &str) -> String {
        return calculate_squares(data).to_string();
    }

    fn part_2(data: &str) -> String {
        String::from("")
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::utility;
    use std::sync::LazyLock;

    static EXAMPLE_DATA: LazyLock<String> = LazyLock::new(|| utility::read_file(Day3::DAY, true));
    static DATA: LazyLock<String> = LazyLock::new(|| utility::read_file(Day3::DAY, false));

    #[test]
    fn part_1_example() {
        assert_eq!(Day3::part_1(&EXAMPLE_DATA), "30");
    }

    #[test]
    fn part_1_example_one() {
        let test_data_1 = "
            #...#\n\
            .....\n\
            .....\n\
            .....\n\
            #...#\n\
        ";
        let test_data_2 = "
            .#..#\n\
            .....\n\
            .....\n\
            .#..#\n\
            .....\n\
        ";
        let test_data_3 = "
            .....\n\
            .....\n\
            .##..\n\
            .##..\n\
            .....\n\
        ";
        let test_data_4 = "
            #.###\n\
            .##.#\n\
            ##.##\n\
            .#.#.\n\
            .##.#\n\
        ";
        assert_eq!(calculate_squares(test_data_1), 1);
        assert_eq!(calculate_squares(test_data_2), 1);
        assert_eq!(calculate_squares(test_data_3), 1);
        assert_eq!(calculate_squares(test_data_4), 1);
    }

    #[test]
    fn part_1_example_two() {
        let test_data_1 = "
            #..#\n\
            .##.\n\
            .##.\n\
            #..#\n\
        ";
        let test_data_2 = "
            #...#\n\
            .....\n\
            ..#.#\n\
            .....\n\
            #.#.#\n\
        ";
        let test_data_3 = "
            #...#..\n\
            .......\n\
            ..#...#\n\
            .......\n\
            #...#..\n\
            .......\n\
            ..#...#\n\
        ";
        let test_data_4 = "
            .##..\n\
            .##.#\n\
            .....\n\
            #.##.\n\
            ..##.\n\
        ";
        assert_eq!(calculate_squares(test_data_1), 2);
        assert_eq!(calculate_squares(test_data_2), 2);
        assert_eq!(calculate_squares(test_data_3), 2);
        assert_eq!(calculate_squares(test_data_4), 2);
    }

    #[test]
    fn part_1_example_five() {
        let test_data_1 = "
            #.#.#\n\
            .....\n\
            #.#.#\n\
            .....\n\
            #.#.#\n\
        ";
        assert_eq!(calculate_squares(test_data_1), 5);
    }

    #[test]
    fn part_1() {
        assert_eq!(Day3::part_1(&DATA), "");
    }

    #[test]
    fn part_2_example() {
        assert_eq!(Day3::part_2(&EXAMPLE_DATA), "");
    }

    #[test]
    fn part_2() {
        assert_eq!(Day3::part_2(&DATA), "");
    }
}
