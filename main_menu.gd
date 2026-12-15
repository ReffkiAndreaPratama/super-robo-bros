extends Control
## Menu utama: mulai permainan atau keluar.


func _ready() -> void:
	($Center/Box/PlayButton as Button).grab_focus()


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game_singleplayer.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
