extends CanvasLayer

class_name Menu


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
