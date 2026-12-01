
use "lib/fs.yap"
use "lib/dyn.yap"
use "lib/str.yap"

fn input_lines_str_dyn(path)
{
	put size = FS::Size(path);
	put src  = FS::Read(path);
	put lines = Dyn::Create();

	put i = 0;
	put base = src;

	lab loop;
		jump skip ~ (src.i) != '\n';
			Dyn::Push(lines, base);
			put src.i = '\0';
			put base = src : (i+1);
		lab skip;

		put i = i + 1;
	jump loop ~ i < size;
		
	return lines;
}


fn input_lines_int_dyn(path)
{
	put str_lines = input_lines_str_dyn(path);
	put int_lines = Dyn::Create();

	put i = 0;
	lab loop;
		Dyn::Push(int_lines, Str::ToInt(Dyn::Ptr(str_lines).i));
		put i = i + 1;
	jump loop ~ i < Dyn::Size(str_lines);
	
	return int_lines;
}



