extends Menu

@export var player: Player

func _on_return_button_pressed() -> void:
	hide()


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_main_beacon_visibility_button_toggled(toggled_on: bool) -> void:
	Options.show_main_beacons = toggled_on


func _on_main_beacon_beam_visibility_button_2_toggled(toggled_on: bool) -> void:
	Options.show_main_beacon_beams = toggled_on


func _on_extra_beacon_visibility_button_3_toggled(toggled_on: bool) -> void:
	Options.show_extra_beacons = toggled_on


func _on_etra_beacon_beam_visibility_button_4_toggled(toggled_on: bool) -> void:
	Options.show_extra_beacon_beams = toggled_on



func _on_enable_flightsim_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Options.current_mode = Options.Mode.FLIGHT_SIM
		player.move_speed = 0
		player.relative_rotation = Vector3.ZERO
	else:
		Options.current_mode = Options.Mode.NORMAL
		player.relative_rotation = Vector3.ZERO


func _on_third_person_toggled(toggled_on: bool) -> void:
	if toggled_on:
		Options.current_flight_sim_perspective = Options.FlightSimPerspective.THIRD
	else:
		Options.current_flight_sim_perspective = Options.FlightSimPerspective.FIRST
