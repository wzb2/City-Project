extends Node

var show_main_beacon_beams: bool = true
var show_extra_beacon_beams: bool = true
var show_main_beacons: bool = true
var show_extra_beacons: bool = true

func _ready():
	ProjectSettings.load_resource_pack("res://game_map_1.pck")
	ProjectSettings.load_resource_pack("res://game_map_2.pck")
	ProjectSettings.load_resource_pack("res://game_map_3.pck")
	ProjectSettings.load_resource_pack("res://game_map_4.pck")
	get_tree().change_scene_to_file("res://scenes/level.tscn")
