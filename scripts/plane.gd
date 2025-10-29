@tool

extends AeroBody3D

class_name FlightSimPlane

const PROPELLER_MAX_RADIANS_PER_TICK: float = 150.0/60.0
const MAX_CIRCLE_A: float = 0.4
const PROPELLER_BLUR_THROTTLE_OFFSET: float = 0.0
const PROPELLER_ACCERLERATION: float = 0.003
const PROPELLER_DECERLERATION: float = 0.05

@onready var circle_material: StandardMaterial3D = %Propeller/Circle.material_override.duplicate()

var current_propeller_rotation_percentage: float = 0
var throttle: float = 0

func _ready() -> void:
	super._ready()
	%Propeller/Circle.material_override = circle_material

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	if Options.current_mode == Options.Mode.FLIGHT_SIM:
		super._integrate_forces(state)
		
		%AeroJetThrusterComponent.throttle = throttle
		
		if throttle > current_propeller_rotation_percentage:
			current_propeller_rotation_percentage = lerp(current_propeller_rotation_percentage, throttle, PROPELLER_ACCERLERATION)
		else:
			current_propeller_rotation_percentage = lerp(current_propeller_rotation_percentage, throttle, PROPELLER_DECERLERATION)
		
		%Propeller.rotate(Vector3.FORWARD, current_propeller_rotation_percentage * PROPELLER_MAX_RADIANS_PER_TICK)
		circle_material.albedo_color = Color(circle_material.albedo_color.r, circle_material.albedo_color.g, circle_material.albedo_color.b, (current_propeller_rotation_percentage - PROPELLER_BLUR_THROTTLE_OFFSET) * MAX_CIRCLE_A)
		
		upadte_labels()
	else:
		queue_free()


const SEA_LEVEL_OFFSET: float = 2.5 * GlobalUnits.IRL_METERS_PER_GAME_METER

func upadte_labels() -> void:
	%AltitudeLabel.text = "Altitude: " + "%05d" % floor(global_position.y - SEA_LEVEL_OFFSET) + "m"
	%SpeedLabel.text = "Airspeed: " + "%03.1f" % (air_speed * 3.6) + "km/h"
	%BearingLabel.text = "Bearing: " + "%03.1f" % wrapf(global_rotation_degrees.y, -180, 180) + "°"
	
	%Ball.global_rotation.x = 0
	%Ball.global_rotation.z = 0
	%Ball.global_rotation.y = global_rotation.y
