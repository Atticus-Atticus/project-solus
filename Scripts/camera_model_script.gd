extends Node3D

@onready var camera_3d: Camera3D = $Hinge/Camera3D
@onready var hinge: Node3D = $Hinge
@onready var anim: AnimationPlayer = $AnimationPlayer

var is_tracking = false
var returning_to_idle = false

var saved_rotation: Vector3

@export var tracking_speed: float = 2.5
@export var return_speed: float = 2.5

var in_trigger = false
# Used to determine whether something has entered the trigger. default false

var character
# Used to determine what the camera will look at


func _process(delta: float) -> void:

	# Character detected
	if in_trigger and character != null:

		# Transition into tracking
		if not is_tracking:
			anim.pause()
			saved_rotation = hinge.global_rotation
			is_tracking = true
			returning_to_idle = false

		# Track character
		var target_rotation = hinge.global_transform.looking_at(
			character.global_position,
			Vector3.UP
		).basis.get_euler()

		# Clamp camera pitch (X axis)
		target_rotation.x = clamp(
			target_rotation.x,
			deg_to_rad(-60.0),
			deg_to_rad(45.0)
		)

		# Smoothly rotate towards character
		hinge.global_rotation = hinge.global_rotation.slerp(
			target_rotation,
			tracking_speed * delta
		)

	# Character no longer detected
	elif is_tracking:

		is_tracking = false
		returning_to_idle = true

	# Return to saved rotation
	if returning_to_idle:

		var current_rotation = hinge.global_rotation

		hinge.global_rotation = hinge.global_rotation.slerp(
			saved_rotation,
			return_speed * delta
		)

		# Check if camera has nearly returned to original rotation
		if current_rotation.distance_to(saved_rotation) < 0.02:

			hinge.global_rotation = saved_rotation
			returning_to_idle = false
			anim.play("CamIdle")

	# Camera FOV controls
	if Input.is_action_pressed("F_Key"):
		camera_3d.fov = clamp(camera_3d.fov + 0.5, 30.0, 110.0)

	if Input.is_action_pressed("R_Key"):
		camera_3d.fov = clamp(camera_3d.fov - 0.5, 30.0, 110.0)


func _make_cam_current():
	camera_3d.make_current()
