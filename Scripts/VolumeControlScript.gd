extends Control


#func _ready() -> void:
	#$Panel/HSlider.value = Globals.MasterVolume

func _on_h_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(value))
	value = Globals.MasterVolume
