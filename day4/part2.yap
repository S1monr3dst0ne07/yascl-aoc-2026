
use "lib/bool.yap"
use "lib/str.yap"
use "lib/dyn.yap"

use "aoc.yap"

fn do_module(line, size, n)
{
	static 21000 ~ buffer;
	Mem::Set(buffer, '?', 21000);

	put i = 0;
	lab loop;
		jump done ~ i == size;

		put buff_index = i % n;
		put buff_color = buffer.buff_index;
		put line_color = line.i;
		put i = i + 1;

		// skip unknown colors
		jump loop      ~  line_color == '?';

		// collision occurs of color in buffer already set
		jump collision ~ (buff_color != '?') & (line_color != buff_color);

		put buffer.buff_index = line_color;
		jump loop;
	lab done;

	return Bool::FALSE;
lab collision;
	return Bool::TRUE;
}

fn do_line(line)
{
	put size = Str::Len(line);
	put n = 0;

	lab loop;
		put n = n + 1;
	jump loop ~ do_module(line, size, n);

	return n;
}

fn merge_lines(lines)
{
	put line = AStr::Create();
	put i = 0;
	lab loop;
		put subline = Dyn::Ptr(lines).i;
		put i = i + 1;

		AStr::AppendStr(line, subline);
	jump loop ~ i < Dyn::Size(lines);

	return AStr::DetachStr(line);
}

fn main()
{
	put lines = input_lines_str_dyn("day4/input.txt");
	put line = merge_lines(lines);

	put total = do_line(line);

	print("%d\n", [total]);
}


