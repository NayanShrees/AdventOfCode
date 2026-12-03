use std::{cmp::Reverse, collections::HashMap};

use crate::days::Day;

pub struct Day1;

const TOP_N: usize = 3;

fn top_n_product(data: &str, top_n: usize, reverse: bool) -> u32 {
    let mut counts: HashMap<&str, usize> = HashMap::default();

    data.lines().for_each(|line| {
        *counts.entry(line.trim()).or_insert(0) += 1;
    });

    let mut ranked: Vec<_> = counts.into_iter().collect();
    if reverse {
        ranked.sort_unstable_by_key(|&(s, count)| (count, s));
    } else {
        ranked.sort_unstable_by_key(|&(s, count)| (Reverse(count), s));
    }
    ranked.iter().take(top_n).fold(1, |mut acc, &(s, _)| {
        acc = acc * s.parse::<u32>().expect("Error parsing string to number");
        return acc;
    })
}

impl Day for Day1 {
    const DAY: u8 = 1;

    fn part_1(data: &str) -> String {
        return top_n_product(data, TOP_N, false).to_string();
    }

    fn part_2(data: &str) -> String {
        return top_n_product(data, TOP_N, true).to_string();
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::utility;
    use std::sync::LazyLock;

    static EXAMPLE_DATA: LazyLock<String> = LazyLock::new(|| utility::read_file(Day1::DAY, true));
    static DATA: LazyLock<String> = LazyLock::new(|| utility::read_file(Day1::DAY, false));

    #[test]
    fn part_1_example() {
        assert_eq!(Day1::part_1(&EXAMPLE_DATA), "186276");
    }

    #[test]
    fn part_1() {
        assert_eq!(Day1::part_1(&DATA), "228101132");
    }

    #[test]
    fn part_2_example() {
        assert_eq!(Day1::part_2(&EXAMPLE_DATA), "193050");
    }

    #[test]
    fn part_2() {
        assert_eq!(Day1::part_2(&DATA), "82294380");
    }
}
