use crate::days::Day;

pub struct Day2;

const REPEATING_WAYPOINT_STR: &str = "roygbv";

fn calculate_waypoint_distance(instruction: &str) -> u32 {
    let (total, _) =
        instruction
            .trim()
            .chars()
            .fold((0_u32, 0_u32), |(mut acc, mut prev), c: char| {
                let str_len = u32::try_from(REPEATING_WAYPOINT_STR.len()).unwrap();
                let pos = u32::try_from(REPEATING_WAYPOINT_STR.find(c).unwrap())
                    .expect("Value too big for u32");
                if pos > prev {
                    acc = acc + (pos - prev);
                    prev = pos;
                } else if pos < prev {
                    acc = acc + ((str_len - prev) + pos);
                    prev = pos;
                } else {
                    acc = acc + str_len;
                }
                return (acc, prev);
            });
    return total;
}

fn maximise_waypoints(instruction: &str) -> String {
    // Start at POS 0, then Len - 1 until end of instruction
    return REPEATING_WAYPOINT_STR
        .chars()
        .take(1)
        .chain(REPEATING_WAYPOINT_STR[1..].chars().rev())
        .fold(String::from(""), |mut rearranged, c| {
            rearranged.extend(std::iter::repeat_n(c, instruction.matches(c).count()));
            return rearranged;
        });
}

impl Day for Day2 {
    const DAY: u8 = 2;

    fn part_1(data: &str) -> String {
        return calculate_waypoint_distance(data).to_string();
    }

    fn part_2(data: &str) -> String {
        let rearranged = maximise_waypoints(data);
        return calculate_waypoint_distance(&rearranged).to_string();
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::utility;
    use std::sync::LazyLock;

    static EXAMPLE_DATA: LazyLock<String> = LazyLock::new(|| utility::read_file(Day2::DAY, true));
    static DATA: LazyLock<String> = LazyLock::new(|| utility::read_file(Day2::DAY, false));

    #[test]
    fn part_1_example() {
        assert_eq!(Day2::part_1(&EXAMPLE_DATA), "16");
    }

    #[test]
    fn part_1_example_roygbv() {
        assert_eq!(Day2::part_1("roygbv"), "11");
    }

    #[test]
    fn part_1_example_vbgyor() {
        assert_eq!(Day2::part_1("vbgyor"), "30");
    }

    #[test]
    fn part_1_example_vvvvvv() {
        assert_eq!(Day2::part_1("vvvvvv"), "35");
    }

    #[test]
    fn part_1() {
        assert_eq!(Day2::part_1(&DATA), "3559");
    }

    #[test]
    fn part_2_example() {
        assert_eq!(Day2::part_2(&EXAMPLE_DATA), "25");
    }

    #[test]
    fn part_2_example_rybryb() {
        assert_eq!(Day2::part_2("rybryb"), "32");
    }

    #[test]
    fn part_2_example_vrvbvg() {
        assert_eq!(Day2::part_2("vrvbvg"), "33");
    }

    #[test]
    fn part_2_example_groovyyoyo() {
        assert_eq!(Day2::part_2("groovyyoyo"), "55");
    }

    #[test]
    fn part_2_example_roygbvroygbvroygbv() {
        assert_eq!(Day2::part_2("roygbvroygbvroygbv"), "103");
    }

    #[test]
    fn part_2() {
        assert_eq!(Day2::part_2(&DATA), "5833");
    }
}
