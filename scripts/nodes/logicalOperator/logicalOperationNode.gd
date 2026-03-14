extends nodeScene
class_name logicalOperationNode

var labelInFlow:Label
var a:CheckButton
var b:CheckButton
var aFixed:LineEdit
var bFixed:LineEdit

var valueA:bool=false
var valueB:bool=false

func _ready() -> void:
	labelInFlow=$HBoxContainer3/labelInFlow as Label
	a=$HBoxContainer/a as CheckButton
	b=$HBoxContainer2/b as CheckButton
	aFixed=$HBoxContainer/aFixed as LineEdit
	bFixed=$HBoxContainer2/bFixed as LineEdit

func _return()->bool:return false
func _refresh()->void:pass

func _lockSlot(lock:bool,lineedit:LineEdit,spinbox:CheckButton,variableAB:String,value:float)->void:
	#spinbox.prefix=prefix
	#spinbox.set_editable(spinboxEditable)
	match lock:
		true:
			lineedit.show()
			spinbox.hide()
		false:
			lineedit.hide()
			spinbox.show()
	match variableAB:
		"a":valueA=value
		"b":valueB=value
	pass

func _newConnectionsAdded(_from_port:int,_to_port:int) -> void:
	_refresh()

func _newConnectionsDisconnected(_from_port:int,_to_port:int)->void:
	_refresh()
	pass

func _on_a_pressed() -> void:
	_refresh()


func _on_b_pressed() -> void:
	_refresh()
