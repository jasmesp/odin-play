package main

import "core:fmt"
import "core:sys/windows"
import "vendor:glfw"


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
	no_clone_needed: int = concatarr_index
	original_karinas: string = "One is plenty. Original.\n"
	so_many_karinas: string = original_karinas
	pointing_is_rude := &original_karinas
	pointing_is_rude^ = "She's used to being pointed at."
	fmt.println(
		"original_karinas:",
		original_karinas,
		"so_many_karinas:",
		so_many_karinas,
		"original_karinas after pointing:",
		original_karinas,
		"pointing_is_rude:",
		pointing_is_rude^,
	)
	// runtimeconcat: string = string(x) + string(y);


	idx_ptr := &concatarr_index
	// for i := 0; i < len(x); i += 1 {
	// 	concatty[i] = x[i]
	// 	idx_ptr^ += 1
	// }
	// for i := 0; i < len(y); i += 1 {
	// 	concatty[i] = y[i]
	// 	idx_ptr^ += 1
	for b in 0 ..< len(x) {
		concatty[idx_ptr^] = x[b]
		idx_ptr^ += 1
	}
	for b in 0 ..< len(y) {
		concatty[idx_ptr^] = y[b]
		idx_ptr^ += 1
	}
	fmt.println("from array: ", string(concatty[:]))
	fmt.println(
		"ptr address:",
		&concatarr_index,
		"stored value:",
		concatarr_index,
		"ptr itself lives at address:",
		&idx_ptr,
		"and has value",
		idx_ptr^,
		"no_clone_needed:",
		no_clone_needed,
	)
	guiExperiment()
}

guiExperiment :: proc() {
	if glfw.Init() != glfw.TRUE {
		return
	}
	defer glfw.Terminate()
	window := glfw.CreateWindow(300, 200, "Hello, Karina!", nil, nil)
	if window != nil {
		glfw.MakeContextCurrent(window)
		for !glfw.WindowShouldClose(window) {
			glfw.PollEvents()
			glfw.SwapBuffers(window)
		}
	}
}


// ➜  odin-play git:(master) ✗ odin run jasplay.odin -file
// Karina is cool.

// So is Minjeong! Don't forget how cool Ning is...
// 47
// original_karinas: She's used to being pointed at. so_many_karinas: One is plenty. Original.
//  original_karinas after pointing: She's used to being pointed at. pointing_is_rude: She's used to being pointed at.
// from array:  So is Minjeong!Don't forget how cool Ning is...
// ptr address: 0x7FFFAFA28398 stored value: 47 ptr itself lives at address: 0x7FFFAFA28328 and has value 47 no_clone_needed: 0
