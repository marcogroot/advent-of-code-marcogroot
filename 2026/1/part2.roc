import "input.txt" as raw_input : Str

main! = |_args| {
	input = raw_input.split_on("\n").keep_if(|str| !str.is_empty())

	freq = input.fold(
		Dict.empty(),
		|acc, x|
			acc.update(
				x,
				|cur| match cur {
					Ok(n) => Ok(n + 1)
					Err(Missing) => Ok(1)
				},
			),
	).to_list()
		.sort_by(|(_, v)| v)
		.take_first(3)
		.map(|(k, _)| I64.from_str(k) ?? 0)
		.fold(1, |acc, x| acc * x)

	dbg freq
	Ok({})
}
