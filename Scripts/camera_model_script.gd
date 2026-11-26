extends Node3D

@onready var camera_3d: Camera3D = $Hinge/Camera3D
@onready var hinge: Node3D = $Hinge
@onready var anim: AnimationPlayer = $AnimationPlayer


var in_trigger = false
# Used to determine whether something has entered the trigger. default false
var character
# Used to determine what the camera will look at


func _process(delta: float) -> void:
	if in_trigger and character != null:
		#anim.pause()
		$Hinge.look_at(character.global_transform.origin)
	#else:
		#anim.play("CamIdle")

	# Camera FOV controls
	if Input.is_action_pressed("F_Key"):
		camera_3d.fov = clamp(camera_3d.fov + 0.5, 30.0, 110.0)

	if Input.is_action_pressed("R_Key"):
		camera_3d.fov = clamp(camera_3d.fov - 0.5, 30.0, 110.0)

func _make_cam_current():
	camera_3d.make_current()
