mod days;
mod utility;

fn main() {
    std::env::args()
        .nth(1)
        .map(|arg| match arg.parse::<u8>() {
            Ok(n) => n,
            Err(err) => {
                eprintln!("Error parsing day to number\nUsage {{}} <day>\n{}", err);
                std::process::exit(1);
            }
        })
        .map_or_else(days::solve_all, days::solve);
}
