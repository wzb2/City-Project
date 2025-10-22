extends Node3D

class_name Beacon

@export_multiline var title: String = "Title"
@export_multiline var description: String = "Description"
@export_multiline var math: String = ""

@export var color: Color = Color.from_rgba8(16, 255, 253, 100)
@export var main: bool = true

func _ready() -> void:
	%TitleLabel.text = title
	%DescriptionLabel.text = description
	%MathLabel.text = math
	
	(%BeaconMesh.material_override as StandardMaterial3D).albedo_color = color
	(%BeaconMesh.material_override as StandardMaterial3D).emission = color

func _process(delta: float) -> void:
	if main:
		if Options.show_main_beacon_beams:
			%BeaconMesh.show()
		else:
			%BeaconMesh.hide()
		if Options.show_main_beacons:
			show()
		else:
			hide()
	else:
		if Options.show_extra_beacon_beams:
			%BeaconMesh.show()
		else:
			%BeaconMesh.hide()
		if Options.show_extra_beacons:
			show()
		else:
			hide()
