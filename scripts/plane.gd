@tool

extends AeroBody3D

const PROPELLER_MAX_RADIANS_PER_SECOND: float = 150
const MAX_CIRCLE_A: float = 0.4
const PROPELLER_BLUR_THROTTLE_OFFSET: float = 0.0
const PROPELLER_ACCERLERATION: float = 0.003
const PROPELLER_DECERLERATION: float = 0.05

@onready var circle_material: StandardMaterial3D = %Propeller/Circle.material_override.duplicate()

var current_propeller_rotation_percentage: float = 0

func _ready() -> void:
	super._ready()
	%Propeller/Circle.material_override = circle_material

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	super._integrate_forces(state)
	
	var throttle: float = %AeroJetThrusterComponent.throttle
	
	if throttle > current_propeller_rotation_percentage:
		current_propeller_rotation_percentage = lerp(current_propeller_rotation_percentage, throttle, PROPELLER_ACCERLERATION)
	else:
		current_propeller_rotation_percentage = lerp(current_propeller_rotation_percentage, throttle, PROPELLER_DECERLERATION)
	
	%Propeller.rotate(Vector3.FORWARD, current_propeller_rotation_percentage * PROPELLER_MAX_RADIANS_PER_SECOND)
	circle_material.albedo_color = Color(circle_material.albedo_color.r, circle_material.albedo_color.g, circle_material.albedo_color.b, (current_propeller_rotation_percentage - PROPELLER_BLUR_THROTTLE_OFFSET) * MAX_CIRCLE_A)
	
