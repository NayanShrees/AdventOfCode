use crate::utility;

mod day_1;
mod day_2;
mod day_3;

const DAYS: &[(u8, fn())] = &[
    (day_1::Day1::DAY, day_1::Day1::solve),
    (day_2::Day2::DAY, day_2::Day2::solve),
    (day_3::Day3::DAY, day_3::Day3::solve),
];

pub fn solve(day: u8) {
    match DAYS.iter().find(|(d, _)| *d == day) {
        Some((_, solve_day)) => solve_day(),
        None => eprintln!("Day {day} not completed yet!"),
    }
}

pub fn solve_all() {
    DAYS.iter().for_each(|(_, solve_day)| solve_day());
}

trait Day {
    const DAY: u8;

    fn part_1(data: &str) -> String;
    fn part_2(data: &str) -> String;

    fn solve() {
        let day = Self::DAY;
        println!("Day {day}");
        let example_data: String = utility::read_file(day, true);
        let data: String = utility::read_file(day, false);
        println!("Part 1 example: {}", Self::part_1(&example_data));
        // println!("Part 1: {}", Self::part_1(&data));
        // println!("Part 2 example: {}", Self::part_2(&example_data));
        // println!("Part 2: {}", Self::part_2(&data));
    }
}
