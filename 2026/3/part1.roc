import "input.txt" as raw_input : Str

main! = |_args| {
	input = raw_input.split_on("\n").map(|row| row.to_utf8())

	check_cell = |r, c| {
		match input.get(r) {
			Ok(row) => match row.get(c) {
				Ok(val) => val == '#'
				Err(_) => False
			}
			Err(_) => False
		}
	}

	get_squares : U64, U64, U64 -> I128
	get_squares = |size, r, c| {
		if size == 0 {
			return 0
		}

		top_right = check_cell(r, c + size)
		bottom_left = check_cell(r + size, c)
		bottom_right = check_cell(r + size, c + size)

		res = if (top_right and bottom_left and bottom_right) 1 else 0

		get_squares(size - 1, r, c) + res
	}

	max = U64.max(
		input.len(),
		match input.first() {
			Ok(row) => row.len()
			Err(_) => 0
		},
	)

	a = input
		.map(|row| row.map_with_index(|val, c| (val, c)))
		.map_with_index(
			|row, r|
				row.map(
					|(val, c)|
						if val == '#' {
							squares = get_squares(max, r, c)
							# dbg (r, c, squares)
							squares
						} else {
							0
						},
				),
		)

	flat = List.join(a)
	ans = flat.fold(0, |acc, x| acc + x)

	dbg ans

	Ok({})
}
