class_name Player
extends CharacterBody2D

signal coin_collected()
signal health_changed(health: int, max_health: int)
signal died()

const WALK_SPEED = 300.0
const ACCELERATION_SPEED = WALK_SPEED * 6.0
const JUMP_VELOCITY = -725.0
## Maximum speed at which the player can fall.
const TERMINAL_VELOCITY = 700
## Kecepatan pantulan saat menginjak musuh.
const STOMP_BOUNCE = -420.0
const HURT_KNOCKBACK = Vector2(280.0, -320.0)
const INVINCIBLE_TIME = 1.4
const FALL_DEATH_Y = 760.0

## The player listens for input actions appended with this suffix.[br]
## Used to separate controls for multiple players in splitscreen.
@export var action_suffix: String = ""
@export var max_health: int = 3

@onready var platform_detector := $PlatformDetector as RayCast2D
@onready var animation_player := $AnimationPlayer as AnimationPlayer
@onready var shoot_timer := $ShootAnimation as Timer
@onready var sprite := $Sprite2D as Sprite2D
@onready var jump_sound := $Jump as AudioStreamPlayer2D
@onready var gun: Gun = sprite.get_node(^"Gun")
@onready var camera := $Camera as Camera2D

var health: int = 3
var _double_jump_charged: bool = false
var _invincible_time: float = 0.0
var _dead: bool = false
var _spawn_position := Vector2.ZERO


func _ready() -> void:
	add_to_group(&"player")
	health = max_health
	_spawn_position = global_position


func _physics_process(delta: float) -> void:
	if _dead:
		return

	if _invincible_time > 0.0:
		_invincible_time -= delta
		sprite.modulate.a = 0.35 if fmod(_invincible_time, 0.16) < 0.08 else 1.0
		if _invincible_time <= 0.0:
			sprite.modulate.a = 1.0

	if is_on_floor():
		_double_jump_charged = true
	if Input.is_action_just_pressed("jump" + action_suffix):
		try_jump()
	elif Input.is_action_just_released("jump" + action_suffix) and velocity.y < 0.0:
		# The player let go of jump early, reduce vertical momentum.
		velocity.y *= 0.6
	# Fall.
	velocity.y = minf(TERMINAL_VELOCITY, velocity.y + get_gravity().y * delta)

	var direction := Input.get_axis("move_left" + action_suffix, "move_right" + action_suffix) * WALK_SPEED
	velocity.x = move_toward(velocity.x, direction, ACCELERATION_SPEED * delta)

	if not is_zero_approx(velocity.x):
		if velocity.x > 0.0:
			sprite.scale.x = 1.0
		else:
			sprite.scale.x = -1.0

	floor_stop_on_slope = not platform_detector.is_colliding()
	move_and_slide()

	_check_enemy_collisions()

	if global_position.y > FALL_DEATH_Y:
		die()
		return

	var is_shooting: bool = false
	if Input.is_action_just_pressed("shoot" + action_suffix):
		is_shooting = gun.shoot(sprite.scale.x)

	var animation := get_new_animation(is_shooting)
	if animation != animation_player.current_animation and shoot_timer.is_stopped():
		if is_shooting:
			shoot_timer.start()
		animation_player.play(animation)


func _check_enemy_collisions() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is Enemy and (collider as Enemy).is_alive():
			if collision.get_normal().y < -0.5:
				# Pemain menginjak musuh dari atas ala Mario Bros.
				(collider as Enemy).destroy()
				velocity.y = STOMP_BOUNCE
				jump_sound.pitch_scale = 1.3
				jump_sound.play()
			else:
				hurt()


func hurt() -> void:
	if _invincible_time > 0.0 or _dead:
		return
	health -= 1
	health_changed.emit(health, max_health)
	if health <= 0:
		die()
		return
	_invincible_time = INVINCIBLE_TIME
	var knockback_dir := -1.0 if sprite.scale.x > 0.0 else 1.0
	velocity = Vector2(knockback_dir * HURT_KNOCKBACK.x, HURT_KNOCKBACK.y)
	jump_sound.pitch_scale = 0.6
	jump_sound.play()


func die() -> void:
	if _dead:
		return
	_dead = true
	health = 0
	health_changed.emit(health, max_health)
	died.emit()
	velocity = Vector2.ZERO
	sprite.visible = false
	await get_tree().create_timer(1.2).timeout
	if not is_inside_tree():
		return
	respawn()


func respawn() -> void:
	_dead = false
	health = max_health
	health_changed.emit(health, max_health)
	global_position = _spawn_position
	velocity = Vector2.ZERO
	sprite.visible = true
	sprite.modulate.a = 1.0
	_invincible_time = 2.0


func is_dead() -> bool:
	return _dead


func get_new_animation(is_shooting: bool = false) -> String:
	var animation_new: String
	if is_on_floor():
		if absf(velocity.x) > 0.1:
			animation_new = "run"
		else:
			animation_new = "idle"
	else:
		if velocity.y > 0.0:
			animation_new = "falling"
		else:
			animation_new = "jumping"
	if is_shooting:
		animation_new += "_weapon"
	return animation_new


func try_jump() -> void:
	if is_on_floor():
		jump_sound.pitch_scale = 1.0
	elif _double_jump_charged:
		_double_jump_charged = false
		velocity.x *= 2.5
		jump_sound.pitch_scale = 1.5
	else:
		return
	velocity.y = JUMP_VELOCITY
	jump_sound.play()
