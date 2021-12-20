extern crate autopilot;
use std::env;
use std::path::Path;
fn avoidloop() -> Result<(), autopilot::mouse::MouseError> {
    let args: Vec<String> = env::args().collect();
    let dirpath = Path::new(&args[1]);
    let update_delay = args[2].parse::<u64>().unwrap();
    let limit_y = args[3].parse::<f64>().unwrap();
    let bounce_speed = args[4].parse::<f64>().unwrap();
    loop {
        let curr_pos = autopilot::mouse::location();
        let x = curr_pos.x;
        let y = curr_pos.y + bounce_speed;
        let y = y + bounce_speed;
        if dirpath.exists() {
            if y < limit_y {
                autopilot::mouse::move_to(autopilot::geometry::Point::new(x, y))?;
            }
        }
        std::thread::sleep(std::time::Duration::from_millis(update_delay));
    }
}
fn main() {
    avoidloop().expect("Unable to move mouse");
}
