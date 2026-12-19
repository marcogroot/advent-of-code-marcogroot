import "input.txt" as raw_input : Str

main! = |_args| {
	input = raw_input.trim().to_utf8()
	freq : Dict(U8, I128)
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
	)

	r = freq.get('r') ?? 0
	o = freq.get('o') ?? 0
	y = freq.get('y') ?? 0
	g = freq.get('g') ?? 0
	b = freq.get('b') ?? 0
	v = freq.get('v') ?? 0

	dbg freq
	ans =
		(6 * r) +
			(6 * o - 1) +
			(6 * y - 1) +
			(6 * g - 1) +
			(6 * b - 1) +
			(6 * v - 1)

	dbg ans
	Ok({})
}

# roygbv
