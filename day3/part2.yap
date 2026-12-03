
use "aoc.yap"


fn build_tree_list(grid)
{
	put size  = Dyn::Size(grid);
	put size2 = size * size;
	put list  = Dyn::Create();

	put i = 0;
	lab loop;
		put x = i % size;
		put y = i / size;

		put pos = (Dyn::Ptr(grid).y).x;
		jump skip ~ pos != '#';
			put coord = (y << 8) | x;
			Dyn::Push(list, coord);
		lab skip;
		put i = i + 1;
	jump loop ~ i < size2;

	return list;
}

fn main()
{
	//put grid  = input_lines_str_dyn("day3/test.txt");
	put grid  = input_lines_str_dyn("day3/input.txt");
	put bound = Dyn::Size(grid) - 1;
	put total = 0;

	put trees = build_tree_list(grid);

	put size  = Dyn::Size(trees);
	put size2 = size * size;

	put i = 0;
	lab loop;
		put origin_idx = i % size;
		put span_idx   = i / size;
		jump skip ~ origin_idx == span_idx;

		put origin_x = ((Dyn::Ptr(trees).origin_idx) >> 0) & 255;
		put origin_y = ((Dyn::Ptr(trees).origin_idx) >> 8) & 255;
		put span_x   = ((Dyn::Ptr(trees).span_idx  ) >> 0) & 255;
		put span_y   = ((Dyn::Ptr(trees).span_idx  ) >> 8) & 255;

		put dx = span_x - origin_x;
		put dy = span_y - origin_y;

		put x0 = origin_x + dy;
		put y0 = origin_y - dx;
		put x1 = x0 + dx;
		put y1 = y0 + dy;

		jump no_tree ~ x0 > bound;
		jump no_tree ~ y0 > bound;
		jump no_tree ~ x1 > bound;
		jump no_tree ~ y1 > bound;

		put t0 = (Dyn::Ptr(grid).y0).x0;
		put t1 = (Dyn::Ptr(grid).y1).x1;

		jump no_tree ~ t0 != '#';
		jump no_tree ~ t1 != '#';
			put total = total + 1;
		lab no_tree;

		lab skip;
		put i = i + 1;
	jump loop ~ i < size2;

	// each square is counted 4 times,
	// by each of its 4 corners.
	put squares = total / 4;

	print("%d\n", [squares]);
}



