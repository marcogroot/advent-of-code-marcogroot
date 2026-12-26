import "input.txt" as raw_input : Str

main! = |_args| {
	input = raw_input.split_on("\n").map(|row| row.to_utf8())

	check_cell : I128, I128 -> Bool
	check_cell = |rr, cc| {
		if (rr < 0) return False
		if (cc < 0) return False

		r = rr.to_u64_wrap()
		c = cc.to_u64_wrap()

		match input.get(r) {
			Ok(row) => match row.get(c) {
				Ok(val) => val == '#'
				Err(_) => False
			}
			Err(_) => False
		}
	}

	tags = input
		.map(|row| row.map_with_index(|val, c| (val, c)))
		.map_with_index(
			|row, r|
				row.map(
					|(val, c)|
						if val == '#' {
							(r, c)
						} else {
							(1000000, 100000)
						},
				),
		).join().keep_if(|(a, b)| a != 1000000 or b != 1000000)

	ans = tags.map_with_index(
		|(aa_r, aa_c), i| {
			a_r = aa_r.to_i128()
			a_c = aa_c.to_i128()
			tags.map_with_index(
				|(bb_r, bb_c), j| {
					b_r = bb_r.to_i128()
					b_c = bb_c.to_i128()
					if i == j {
						False
					}
					else if (b_r < a_r) or (b_c <= a_c) {
						False
					}
					else if a_r == b_r {
						# same row
						len = b_c - a_c
						bottom_right = check_cell(b_r + len, b_c)
						bottom_left = check_cell(a_r + len, a_c)
						bottom_right and bottom_left
					} else {
						# (a_r < b_r)
						# assert(b_c > a_c)

						x = b_r - a_r
						y = b_c - a_c

						# dbg ("x", x, "y", y)

						next_r = b_r + y
						next_c = b_c - x

						next_next_r = next_r - x
						next_next_c = next_c - y

						bottom_left = check_cell(next_r, next_c)
						bottom_right = check_cell(next_next_r, next_next_c)

						# dbg ("bl", bottom_left, "br", bottom_right)
						if bottom_left and bottom_right {
							dbg (a_r, a_c, b_r, b_c, next_r, next_c, next_next_r, next_next_c)
						}
						bottom_left and bottom_right
					}
				},
			)
		},
	).join().count_if(|e| e)

	dbg ans

	Ok({})
}
