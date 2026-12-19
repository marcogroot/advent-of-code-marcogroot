import "input.txt" as raw_input : Str

main! = |_args| {
	mapping = Dict.empty()
		.insert('r', 0)
		.insert('o', 1)
		.insert('y', 2)
		.insert('g', 3)
		.insert('b', 4)
		.insert('v', 5)

	input : List(U64)
	input = raw_input.trim().to_utf8().map(|c| mapping.get(c) ?? '?')

	dfs : U64, U64, U64 -> U64
	dfs = |
		input_index,
		roygbv,
		total,
	| {
		# dbg total
		if input_index == input.len() {
			return total
		}

		curr : U64
		curr = input.get(input_index) ?? 0

		next = input_index + 1
		if curr == roygbv {
			dfs(next, roygbv, total + 6)
		}
		else if curr > roygbv {
			add = curr - roygbv
			dfs(next, curr, total + add)
		} else {
			add = 5 - roygbv + curr + 1
			dfs(next, curr, total + add)
		}
	}

	ans = dfs(0, 0, 0)
	dbg ans
	Ok({})
}
