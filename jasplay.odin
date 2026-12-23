package main

import "core:fmt"
import "core:strings"


main :: proc() {
	fmt.println("Karina is cool.\n")
	x: string = "So is Minjeong."
	y: string = "So is Ning"
	concat_array: [1024]int = {x, y}
	fmt.println(strings.concat(concat_array))


}
