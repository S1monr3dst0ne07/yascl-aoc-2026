
use "aoc.yap"

fn min(x, y)
{
	jump x_smaller ~ x < y;
	jump y_smaller        ;

	lab x_smaller; return x;
	lab y_smaller; return y;
}


fn main()
{
	put lines = input_lines_str_dyn("day3/input.txt");
	put total = 0;

	put x = 0;
	lab loop_x;
		jump done_x ~ x == Dyn::Size(lines);

		put y = 0;
		lab loop_y;
			jump done_y ~ y == Dyn::Size(lines);

			put pos0 = (Dyn::Ptr(lines).y).x;
			jump done_z ~ pos0 != '#';

			put z = 0;
			put z_limit = min(x, y);
			lab loop_z;
				jump done_z ~ z == z_limit;

				put xp = x - (z + 1);
				put yp = y - (z + 1);

				put pos1 = (Dyn::Ptr(lines).y ).xp;
				put pos2 = (Dyn::Ptr(lines).yp).x ;
				put pos3 = (Dyn::Ptr(lines).yp).xp;

				put total = total + (
					(pos1 == '#') &
					(pos2 == '#') &
					(pos3 == '#')
				);

				put z = z + 1;
				jump loop_z;
			lab done_z;

			put y = y + 1;
			jump loop_y;
		lab done_y;

		put x = x + 1;
		jump loop_x;
	lab done_x;

	print("%d\n", [total]);
}



