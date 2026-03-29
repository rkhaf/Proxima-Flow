extends nodeScene

@onready var linedit=$HBoxContainer/LineEdit as LineEdit

#func _ready() -> void:
	#category="FLOW_CONTROL"

func _eksekusi()->void:
	#print(str(self.name)," >>>>> ",str(nextNode))
	workspace.printing_module_scene._clearLog()
	super._eksekusi()
