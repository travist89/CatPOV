extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var camera = $Camera3D
@onready var paw_base = $Camera3D/PawBase
@onready var attack_area = $Camera3D/AttackArea
@onready var climb_raycast = $ClimbRayCast
@onready var cleanliness_label = $Camera3D/UI/CleanlinessLabel

var is_using_paw = false
var cleanliness = 100.0

func _ready():
	pass

func _process(delta):
	cleanliness -= 2.0 * delta
	cleanliness = clamp(cleanliness, 0.0, 100.0)
	if cleanliness_label:
		cleanliness_label.text = "Cleanliness: %d%%" % int(cleanliness)

	if Input.is_key_pressed(KEY_Q) and not is_using_paw:
		play_paw_animation("attack")
	elif Input.is_key_pressed(KEY_E) and not is_using_paw:
		play_paw_animation("climb")
		if climb_raycast.is_colliding():
			velocity.y = JUMP_VELOCITY * 1.2
	elif Input.is_key_pressed(KEY_R) and not is_using_paw:
		play_paw_animation("groom")
		cleanliness += 15.0
		cleanliness = clamp(cleanliness, 0.0, 100.0)

func get_speed_multiplier() -> float:
	if cleanliness < 30.0:
		return 0.5
	elif cleanliness < 60.0:
		return 0.75
	return 1.0

func play_paw_animation(anim_name: String):
	is_using_paw = true
	paw_base.visible = true
	var tween = create_tween()
	var original_pos = Vector3(0.15, -0.2, -0.3)
	paw_base.position = original_pos
	
	if anim_name == "attack":
		tween.tween_property(paw_base, "position", Vector3(0.0, -0.1, -0.5), 0.1).set_trans(Tween.TRANS_SINE)
		
		# Hit logic
		var bodies = attack_area.get_overlapping_bodies()
		for body in bodies:
			if body is RigidBody3D:
				var force_dir = -camera.global_transform.basis.z + Vector3.UP * 0.2
				body.apply_central_impulse(force_dir.normalized() * 5.0)
		
		tween.tween_property(paw_base, "position", original_pos, 0.2).set_trans(Tween.TRANS_SINE)
	elif anim_name == "climb":
		tween.tween_property(paw_base, "position", Vector3(0.15, 0.1, -0.4), 0.1).set_trans(Tween.TRANS_SINE)
		tween.tween_property(paw_base, "position", Vector3(0.15, -0.3, -0.3), 0.1).set_trans(Tween.TRANS_SINE)
		tween.tween_property(paw_base, "position", original_pos, 0.05).set_trans(Tween.TRANS_SINE)
	elif anim_name == "groom":
		tween.tween_property(paw_base, "position", Vector3(0.0, -0.05, -0.15), 0.3).set_trans(Tween.TRANS_SINE)
		tween.tween_property(paw_base, "position", Vector3(0.05, -0.05, -0.15), 0.2).set_trans(Tween.TRANS_SINE)
		tween.tween_property(paw_base, "position", Vector3(-0.05, -0.05, -0.15), 0.2).set_trans(Tween.TRANS_SINE)
		tween.tween_property(paw_base, "position", original_pos, 0.3).set_trans(Tween.TRANS_SINE)
		
	tween.tween_callback(func():
		is_using_paw = false
		paw_base.visible = false
	)

func _physics_process(delta):
	# Handle character turning with arrow keys (similar to right-click drag)
	var turn = Input.get_action_strength("cam_left") - Input.get_action_strength("cam_right")
	
	if turn != 0:
		# Snap camera back to center if it was moved with left click
		if abs(camera.rotation.y) > 0.001:
			rotate_y(camera.rotation.y)
			camera.rotation.y = 0
			
		var arrow_turn_speed = 2.0 * delta
		rotate_y(turn * arrow_turn_speed)

	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Handle Jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movement controls
	var input_dir = Vector2.ZERO
	# W/S and Up/Down arrows for forward/backward
	input_dir.y = Input.get_action_strength("move_backward") - Input.get_action_strength("move_forward")
	# A/D for strafing (sideways movement)
	input_dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	
	if input_dir.length_squared() > 1.0:
		input_dir = input_dir.normalized()
		
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var current_speed = SPEED * get_speed_multiplier()

	if direction:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)

	move_and_slide()
