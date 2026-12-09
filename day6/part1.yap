
use "aoc.yap"

seq Light
{
	PRESENT,
	DEPTH,
	C0, C1, C2, C3,
}

fn token(line, delim)
{
	put i = 0;
	lab loop;
		put char = line.i;
		jump done ~ char == delim;
		jump term ~ char == '\0';

		put i = i + 1;
		jump loop;
	lab done;

	put line.i = '\0';
	return line : (i + 1);
lab term;
	return line : (i);
}


fn write(light, id)
{
	jump skip_c0 ~ light.Light::C0;
		put light.Light::C0 = id;
		jump done;
	lab skip_c0;
	jump skip_c1 ~ light.Light::C1;
		put light.Light::C1 = id;
		jump done;
	lab skip_c1;
	jump skip_c2 ~ light.Light::C2;
		put light.Light::C2 = id;
		jump done;
	lab skip_c2;
	jump skip_c3 ~ light.Light::C3;
		put light.Light::C3 = id;
		jump done;
	lab skip_c3;

lab done;
}

fn link(grid, id, other)
{
jump done ~ id    == 0;
jump done ~ other == 0;
	put light = grid : (id * Light);
	put light.Light::PRESENT = Bool::TRUE;
	write(light, other);
lab done;
}


fn parse(lines)
{
	static Light * 5000 ~ grid;

	put i = 0;
	lab loop;
		put line = Dyn::Ptr(lines).i;
		put id_str = line; put line = token(line, '-');
		put c0_str = line; put line = token(line, ',');
		put c1_str = line; put line = token(line, ',');
		put c2_str = line; put line = token(line, ',');
		put c3_str = line; put line = token(line, ',');

		put id = Str::ToInt(id_str);
		put c0 = Str::ToInt(c0_str);
		put c1 = Str::ToInt(c1_str);
		put c2 = Str::ToInt(c2_str);
		put c3 = Str::ToInt(c3_str);

		link(grid, id, c0);
		link(grid, id, c1);
		link(grid, id, c2);
		link(grid, id, c3);
		link(grid, c0, id);
		link(grid, c1, id);
		link(grid, c2, id);
		link(grid, c3, id);

		put i = i + 1;
	jump loop ~ i < Dyn::Size(lines);

	return grid;
}

fn degree(light)
{
	return
		((light.Light::C0) != 0) +
		((light.Light::C1) != 0) +
		((light.Light::C2) != 0) +
		((light.Light::C3) != 0) ;
}

fn corner(grid)
{
	put corner = 0;
	put i = 0;
	lab loop;
		jump done ~ i == 5000;

		put i = i + 1;
		put light = grid : (Light * i);

		jump loop ~ Bool::Not(light.Light::PRESENT);
		jump loop ~ degree(light) != 2;
			put corner = i;
		jump loop;
	lab done;

	return corner;
}


fn gauge(grid, id, depth)
{
	put light = grid : (Light * id);

jump force ~ (light.Light::DEPTH) > depth;
jump done ~ light.Light::DEPTH;
	lab force;

	jump no_edge ~ degree(light) != 2;
		put depth = 1;
	lab no_edge;

	put light.Light::DEPTH = depth;
	gauge(grid, light.Light::C0, depth + 1);
	gauge(grid, light.Light::C1, depth + 1);
	gauge(grid, light.Light::C2, depth + 1);
	gauge(grid, light.Light::C3, depth + 1);

lab done;
}

fn find(grid)
{
	put i = 0;
	put max_depth = 0;
	put max_id    = 0;
	lab loop;
		put light = grid : (Light * i);

		jump skip ~ (light.Light::DEPTH) < max_depth;
			put max_depth = light.Light::DEPTH;
			put max_id    = i;
		lab skip;
		put i = i + 1;
	jump loop ~ i < 5000;

	print("max_depth: %d\n", [max_depth]);
	return max_id;
}


fn main()
{
	//put lines = input_lines_str_dyn("day6/test.txt");
	put lines = input_lines_str_dyn("day6/input.txt");

	put grid    = parse (lines);
	put corner  = corner(grid);
	put deepest = gauge(grid, corner, 1);

	put sol = find(grid);

	print("%d\n", [sol]);
}





