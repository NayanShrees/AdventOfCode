const EXAMPLE_FILE_NAME: &str = "example.txt";
const DATA_FILE_NAME: &str = "data.txt";

pub fn read_file(day: u8, example: bool) -> String {
    let file_name = if example {
        EXAMPLE_FILE_NAME
    } else {
        DATA_FILE_NAME
    };
    let file_path = format!("assets/day_{day}/{file_name}");
    let data = match std::fs::read_to_string(file_path) {
        Ok(d) => d,
        Err(err) => {
            println!("Error reading file: {err}");
            std::process::exit(1);
        }
    };
    return data;
}
