class_name Hud
extends CanvasLayer
## HUD permainan: nyawa, koin, tombol pause, petunjuk singkat, dan panel menang.

signal pause_pressed
signal retry_pressed
signal menu_pressed

const HINT_DELAY := 6.0

@onready var coins_counter := $Root/CoinsCounter as CoinsCounter
@onready var hearts: Array[TextureRect] = [
	$Root/Hearts/Heart1 as TextureRect,
	$Root/Hearts/Heart2 as TextureRect,
	$Root/Hearts/Heart3 as TextureRect,
]
@onready var win_panel := $Root/WinPanel as Control
@onready var win_coins := $Root/WinPanel/Center/Box/CoinsLabel as Label
@onready var hint := $Root/Hint as Label


func _ready() -> void:
	add_to_group(&"hud")
	win_panel.hide()
	($Root/PauseButton as Button).pressed.connect(pause_pressed.emit)
	($Root/WinPanel/Center/Box/MenuButton as Button).pressed.connect(menu_pressed.emit)
	($Root/WinPanel/Center/Box/RetryButton as Button).pressed.connect(retry_pressed.emit)
	_fade_out_hint()


func _fade_out_hint() -> void:
	var tween := create_tween()
	tween.tween_interval(HINT_DELAY)
	tween.tween_property(hint, ^"modulate:a", 0.0, 0.8)


func collect_coin() -> void:
	coins_counter.collect_coin()


func set_health(value: int, max_value: int) -> void:
	for i in hearts.size():
		var filled := i < value and i < max_value
		hearts[i].modulate = Color.WHITE if filled else Color(0.25, 0.25, 0.25, 0.55)


func show_win() -> void:
	win_coins.text = "Koin terkumpul: %d" % coins_counter.get_coins()
	win_panel.show()
	get_tree().paused = true


func is_win_visible() -> bool:
	return win_panel.visible
