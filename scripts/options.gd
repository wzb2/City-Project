extends Node

var menu_list: Array[Menu]
var menu_open: bool:
	get():
		return menu_list.any(func(menu: Menu): return menu.visible)

var show_main_beacon_beams: bool = true
var show_extra_beacon_beams: bool = true
var show_main_beacons: bool = true
var show_extra_beacons: bool = true

enum Mode {NORMAL, FLIGHT_SIM}
enum FlightSimPerspective {FIRST, THIRD}

var current_mode: Mode = Mode.NORMAL
var current_flight_sim_perspective: FlightSimPerspective = FlightSimPerspective.FIRST
