extends CharacterBody3D

@export var follow_target: Node3D
@export var move_speed: float = 2.5
@export var acceleration: float = 5.0
@export var update_interval: float = 0.3
@export var stopping_distance: float = 0.1
@export var slowdown_distance: float = 3.0
@export var movement_delay: float = 0.25

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D

var update_timer: float = 0.0
var delay_timer: float = 0.0
var is_following: bool = false

func _ready() -> void:
	if follow_target:
		add_collision_exception_with(follow_target)

	delay_timer = movement_delay

func _physics_process(delta: float) -> void:
	if follow_target == null:
		return

	# Initial movement delay
	if not is_following:
		delay_timer -= delta

		if delay_timer <= 0.0:
			is_following = true
		else:
			velocity = Vector3.ZERO
			move_and_slide()
			return

	update_timer -= delta

	# Update target position periodically
	if update_timer <= 0.0:
		nav_agent.target_position = follow_target.global_position
		update_timer = update_interval

	var distance_to_target = global_position.distance_to(follow_target.global_position)

	# Stop when close enough
	if distance_to_target <= stopping_distance:
		velocity = Vector3.ZERO
		move_and_slide()
		return

	# Get next navigation point
	var next_position = nav_agent.get_next_path_position()
	var direction = global_position.direction_to(next_position)

	# Calculate slowdown as we approach the target
	var speed_factor = clamp(
		(distance_to_target - stopping_distance) / slowdown_distance,
		0.0,
		1.0
	)

	var target_velocity = direction * move_speed * speed_factor

	# Accelerate and decelerate smoothly
	velocity = velocity.move_toward(target_velocity, acceleration * delta)

	move_and_slide()
