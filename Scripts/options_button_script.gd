extends Button

@onready var options_panel: Control = $"../../../../Options Panel"
#@onready var scene: PackedScene = preload("res://Scenes/User Interface/Menus/Options.tscn")

func _on_mouse_entered() -> void:
	$".".set_text(">> Options <<")

func _on_mouse_exited() -> void:
	$".".set_text("> Options <")

func _on_pressed() -> void:
	#var LoadedScene = scene.instantiate()
	#add_child(LoadedScene)
	if options_panel != null:
		options_panel._open_menu()
	elif options_panel == null:
		$"../../../Options Panel"._open_menu()
