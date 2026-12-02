
use "aoc.yap"


fn count(input)
{
	static 128 ~ histo;

	put i = 0;
	lab loop;
		put char = input.i;
		put i = i + 1;

		put histo.char = (histo.char) + 1;
	jump loop ~ char;

	return [
		// think about it.
		// it'll make sense.
		histo.'r',
		histo.'v',
		histo.'b',
		histo.'g',
		histo.'y',
		histo.'o',
	];
}

fn main()
{
	//put input_lines = input_lines_str_dyn("day2/test.txt");
	put input_lines = input_lines_str_dyn("day2/input.txt");
	put input = Dyn::Ptr(input_lines).0;

	put counts = count(input);

	put i = 0;
	put last = 0;
	put total = 1;

	lab loop;
		jump done ~ i == 6;
		put count = counts.i;
		put i = i + 1;

	jump loop ~ count == 0;
		put total = total + 6 - (i - last);
		put last = i;
	jump loop ~ count == 1;
		put total = total + ((count-1) * 6);
	jump loop;

lab done;
	print("%d\n", [total]);
}

