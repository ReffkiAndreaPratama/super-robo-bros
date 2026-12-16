extends Control
## Menu utama: mulai permainan atau keluar.


func _ready() -> void:
	($Center/Box/PlayButton as Button).grab_focus()
	var version := str(ProjectSettings.get_setting("application/config/version", "1.0"))
	($Credit as Label).text = "(c) 2026 Reffki Andrea Pratama - v%s" % version


func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://game_singleplayer.tscn")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
