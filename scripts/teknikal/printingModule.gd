extends Window
class_name PrintingModule

#@onready var label: Label = $PanelContainer/MarginContainer/ScrollContainer/Label
@onready var label: RichTextLabel = $MarginContainer/PanelContainer/label

func _clearLog()->void:
	label.text=""
	
func _addLog(text:String)->void:
	if !self.visible:self.show()
	label.text+=text+"\n"

func _addLogSystem(text:String)->void:
	if !self.visible:self.show()
	label.text+="[color=yellow][SYSTEM LOG] [/color]"+text+"\n"
	pass

func _on_close_requested() -> void:
	self.hide()
	label.text=""
