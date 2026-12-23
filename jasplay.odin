package main

import "core:fmt"


main :: proc() {
	fmt.println("Karina is cool.\n")
	x: string = "So is Minjeong!"
	y: string = "Don't forget how cool Ning is..."
	fmt.println(x, y)
	len_x: int = len(x)
	len_y: int = len(y)
	fmt.println(len_x + len_y)
	concatty: [47]byte
	len_concatty: int = 47
	concatarr_index: int = 0
	idx_ptr := &concatarr_index
	// for i := 0; i < len(x); i += 1 {
	// 	concatty[i] = x[i]
	// 	idx_ptr^ += 1
	// }
	// for i := 0; i < len(y); i += 1 {
	// 	concatty[i] = y[i]
	// 	idx_ptr^ += 1
	for b in 0..<len(x) {
		concatty[idx_ptr^] = x[b]
		idx_ptr^ += 1
	}
	for b in 0..<len(y) {
		concatty[idx_ptr^] = y[b]
		idx_ptr^ += 1
	}
	fmt.println("from array: ", string(concatty[:]))
	

}

