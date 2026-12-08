
use "lib/debug.yap"
use "lib/chunk.yap"
use "lib/str.yap"

seq Opcode
{
	NOP ,
	PUSH,
	MUL ,
	DIV ,
	REPL,
	OCT ,
	DROP,
}

seq Node
{
	OP, A, B
}

fn mknode(op, a, b)
{
	put node = Chunk::New(Node);
	put node.Node::OP = op;
	put node.Node::A  = a;
	put node.Node::B  = b;
	return node;
}

fn input()
{
	// my input was this: [bksp] [0->3] [*6] [7] [oct] [*8] [1] [1->9] [/2]
	// replace the operations below with yours. (i'm too lazy to do parsing)

	put insts = Dyn::Create();
	Dyn::Push(insts, mknode(Opcode::NOP       ));

	Dyn::Push(insts, mknode(Opcode::DROP      ));
	Dyn::Push(insts, mknode(Opcode::REPL, 0, 3));
	Dyn::Push(insts, mknode(Opcode::MUL , 6   ));
	Dyn::Push(insts, mknode(Opcode::PUSH, 7   ));
	Dyn::Push(insts, mknode(Opcode::OCT       ));
	Dyn::Push(insts, mknode(Opcode::MUL , 8   ));
	Dyn::Push(insts, mknode(Opcode::PUSH, 1   ));
	Dyn::Push(insts, mknode(Opcode::REPL, 1, 9));
	Dyn::Push(insts, mknode(Opcode::DIV , 2   ));
	return insts;
}

fn test()
{
	// [9] [*9] [/2] [1->9] [oct] [bksp]

	put insts = Dyn::Create();
	Dyn::Push(insts, mknode(Opcode::NOP       ));

	Dyn::Push(insts, mknode(Opcode::PUSH, 9   ));
	Dyn::Push(insts, mknode(Opcode::MUL , 9   ));
	Dyn::Push(insts, mknode(Opcode::DIV , 2   ));
	Dyn::Push(insts, mknode(Opcode::REPL, 1, 9));
	Dyn::Push(insts, mknode(Opcode::OCT       ));
	Dyn::Push(insts, mknode(Opcode::DROP      ));

	return insts;
}


fn octal(x)
{
	return Str::ToInt(Str::FromIntBase(x, 8));
}

fn replace(x, num_a, num_b)
{
	put tmp = Str::FromInt(x);
	put a = num_a + '0';
	put b = num_b + '0';

	put i = 0;
	lab loop;
		jump skip ~ (tmp.i) != a;
			put tmp.i = b;
		lab skip;
		put i = i + 1;
	jump loop ~ tmp.i;

	return Str::ToInt(tmp);
}


fn run_inst(node, state)
{
	put opcode = node.Node::OP;
	put a = node.Node::A;
	put b = node.Node::B;

	jump nop  ~ opcode == Opcode::NOP;
	jump push ~ opcode == Opcode::PUSH;
	jump mul  ~ opcode == Opcode::MUL;
	jump div  ~ opcode == Opcode::DIV;
	jump repl ~ opcode == Opcode::REPL;
	jump oct  ~ opcode == Opcode::OCT;
	jump drop ~ opcode == Opcode::DROP;

lab nop ; return state;
lab push; return (state * 10) + a;
lab mul ; return state * a;
lab div ; return state / a;
lab repl; return replace(state, a, b);
lab oct ; return octal  (state);
lab drop; return state / 10;
}

fn run_prog(prog)
{
	put state = 0;

	put i = 0;
	lab loop;
		put state = run_inst(prog.i, state);
		put i = i + 1;
	jump loop ~ i < 3;
	
	return state;
}


fn permu(input, prog, level, num)
{
	jump bottom ~ level == 0;
	put level = level - 1;

	put i = 0;
	lab loop;
		put inst = Dyn::Ptr(input).i;
		put prog.level = inst;
		permu(input, prog, level, num);

		put i = i + 1;
	jump loop ~ i < Dyn::Size(input);

lab bottom;
	put res = run_prog(prog);
	put num.res = Bool::TRUE;
}


fn main()
{
	static 3    ~ prog;
	static 1000 ~ num;

	permu(input(), prog, 3, num);

	put i = 0;
	put sum = 0;
	lab loop;
		put sum = sum + ((num.i) * i);
		put i = i + 1;
	jump loop ~ i < 1000;

	print("%d\n", [sum]);
}


