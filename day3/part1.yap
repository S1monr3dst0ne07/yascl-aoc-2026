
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

	put size  = Dyn::Size(lines);
	put size2 = size * size;

	put i = 0;
	lab loop;
		put x = i % size;
		put y = i / size;

		put pos0 = (Dyn::Ptr(lines).y).x;
		jump skip ~ pos0 != '#';

		put z = 0;
		put limit = min(x, y);
		jump skip ~ limit == 0;

		lab inner;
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
		jump inner ~ z < limit;

		lab skip;
		put i = i + 1;
	jump loop ~ i < size2;

	print("%d\n", [total]);
}



