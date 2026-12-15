class_name Game
extends Node


@onready var _pause_menu := $InterfaceLayer/PauseMenu as PauseMenu
@onready var _hud := $InterfaceLayer/Hud as Hud
@onready var _player := $Level/Player as Player


func _ready() -> void:
	_player.coin_collected.connect(_hud.collect_coin)
	_player.health_changed.connect(_hud.set_health)
	_hud.set_health(_player.health, _player.max_health)
	_hud.pause_pressed.connect(toggle_pause)
	_hud.retry_pressed.connect(_on_retry_pressed)
	_hud.menu_pressed.connect(_on_menu_pressed)


func _unhandled_input(input_event: InputEvent) -> void:
	if input_event.is_action_pressed(&"toggle_fullscreen"):
		var mode := DisplayServer.window_get_mode()
		if mode == DisplayServer.WINDOW_MODE_FULLSCREEN or \
				mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		else:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		get_tree().root.set_input_as_handled()

	elif input_event.is_action_pressed(&"toggle_pause"):
		toggle_pause()
		get_tree().root.set_input_as_handled()


func toggle_pause() -> void:
	if _hud.is_win_visible():
		return
	var tree := get_tree()
	tree.paused = not tree.paused
	if tree.paused:
		_pause_menu.open()
	else:
		_pause_menu.close()


func _on_retry_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
