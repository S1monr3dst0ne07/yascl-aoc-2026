
use "aoc.yap"

fn main()
{
	//put input_lines = input_lines_str_dyn("day2/test.txt");
	put input_lines = input_lines_str_dyn("day2/input.txt");

	put input_string = Dyn::Ptr(input_lines).0;
	put input_count  = Str::Len(input_string);

	put waypoints_table = "roygbv";
	put waypoints_count = Str::Len(waypoints_table);

	put idx_way   = 0;
	put idx_input = 0;

	lab loop;
		put goal_waypoint = input_string.idx_input;
		put curr_waypoint = waypoints_table.(idx_way % waypoints_count);

		put idx_way   = idx_way   + 1;
		put idx_input = idx_input + (curr_waypoint == goal_waypoint);

	jump loop ~ idx_input < input_count;
	put idx_way = idx_way - 1;

	print("%d\n", [idx_way]);
}

