
use "lib/chunk.yap"

use "aoc.yap"


fn count(histo, input)
{
	put i = 0;
	lab loop;
		put idx = Dyn::Ptr(input).i;
		put histo.idx = (histo.idx) + 1;

		put i = i + 1;
	jump loop ~ i < Dyn::Size(input);
}

fn extract(histo)
{
	put max_idx   = 0;
	put max_value = 0 - 1;

	put i = 0;
	lab loop;
		put value = histo.i;
		jump skip ~ value == 0; // at least one
		jump skip ~ value > max_value;
			put max_idx   = i;
			put max_value = value;
		lab skip;
		put i = i + 1;
	jump loop ~ i < Chunk::Size(histo);


	// zero out value so it can't be found
	// in next extraction round.

	put histo.max_idx = 0;
	return max_idx;
}


fn main()
{
	//put input = input_lines_int_dyn("day1/test.txt");
	put input = input_lines_int_dyn("day1/input.txt");
	put histo = Chunk::New(1000);
	Mem::Set(histo, 0, Chunk::Size(histo));
	count(histo, input);

	put answer =
		extract(histo) *
		extract(histo) *
		extract(histo) ;

	print("answer: %d\n", [answer]);
}


