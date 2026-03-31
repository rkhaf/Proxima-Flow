extends Control

@onready var texture_rect:  = $TextureRect as TextureRect
@onready var animation_player:  = $AnimationPlayer as AnimationPlayer

func _debug()->void:
	print("setengah")

func _changeScene(textureRect:TextureRect)->void:
	if textureRect!=null:
		if textureRect.texture!=null:
			texture_rect.texture=textureRect.texture
			
			#await get_tree().create_timer(3).timeout
			animation_player.play("start")
			#print("kepanggil")
			await animation_player.animation_finished
			#await get_tree().create_timer(animation_player.current_animation_length).timeout
			get_tree().change_scene_to_file("res://scenes/teknikal/workspace_scene.tscn")
			animation_player.play_backwards("start")
			#print("kepanggil2")
		#else:print("textureRect.texture null")
	#else:print("textureRect null")
	pass
