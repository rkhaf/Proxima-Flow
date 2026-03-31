extends Control

@onready var texture_rect:  = $TextureRect as TextureRect


func _load()->void:
	#print("test"
	#print(str(get_tree().change_scene_to_file("res://scenes/teknikal/workspace_scene.tscn")))
	#print("intro "+str(texture_rect))
	#print("intro "+str(texture_rect.texture))
	TransitionManager._changeScene(texture_rect)
	pass
