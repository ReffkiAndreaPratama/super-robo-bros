extends Control
## Menata tombol sentuh (kiri/kanan/lompat/tembak) agar menempel di sudut layar,
## skalanya menyesuaikan ukuran layar, dan memberi feedback saat ditekan.

@export var ui_scale: float = 0.85
@export var margin: float = 18.0
@export var gap: float = 10.0
## Durasi getar (ms) saat tombol ditekan. 0 = tanpa getar.
@export var haptic_duration_ms: int = 12

const LEFT_TEXTURE := preload("res://gui/touch_button_left.webp")
const RIGHT_TEXTURE := preload("res://gui/touch_button_right.webp")
const JUMP_TEXTURE := preload("res://gui/touch_button_jump.webp")
const FIRE_TEXTURE := preload("res://gui/touch_button_fire.webp")
const PRESSED_TINT := Color(0.72, 0.72, 0.72, 1.0)

@onready var left: TouchScreenButton = $Left
@onready var right: TouchScreenButton = $Right
@onready var jump: TouchScreenButton = $Jump
@onready var fire: TouchScreenButton = $Fire


func _ready() -> void:
	left.texture_normal = LEFT_TEXTURE
	right.texture_normal = RIGHT_TEXTURE
	jump.texture_normal = JUMP_TEXTURE
	fire.texture_normal = FIRE_TEXTURE
	for button in [left, right, jump, fire]:
		button.pressed.connect(_on_button_pressed.bind(button))
		button.released.connect(_on_button_released.bind(button))
	resized.connect(_layout)
	_layout()


func _layout() -> void:
	var scale_factor := ui_scale * clampf(size.y / 480.0, 0.75, 2.0)
	var scaled_margin := margin * scale_factor
	var scaled_gap := gap * scale_factor
	var texture_size := LEFT_TEXTURE.get_size() * scale_factor
	var half := texture_size * 0.5

	for button in [left, right, jump, fire]:
		(button as TouchScreenButton).scale = Vector2(scale_factor, scale_factor)

	var bottom_y := size.y - scaled_margin - half.y
	left.position = Vector2(scaled_margin + half.x, bottom_y)
	right.position = Vector2(scaled_margin + texture_size.x + scaled_gap + half.x, bottom_y)
	jump.position = Vector2(size.x - scaled_margin - half.x, bottom_y)
	fire.position = Vector2(size.x - scaled_margin - half.x, bottom_y - texture_size.y - scaled_gap)


func _on_button_pressed(button: TouchScreenButton) -> void:
	button.modulate = PRESSED_TINT
	if haptic_duration_ms > 0 and OS.has_feature("mobile"):
		Input.vibrate_handheld(haptic_duration_ms)


func _on_button_released(button: TouchScreenButton) -> void:
	button.modulate = Color.WHITE
