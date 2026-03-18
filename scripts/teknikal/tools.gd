extends Node
var digits=["0"]
var sub_digits = ["₀","₁","₂","₃","₄","₅","₆","₇","₈","₉"]

func getSubscript(num:int) -> String:
	var result = ""
	for c in str(num):
		result += sub_digits[int(c)]
	return result

func _generateNewSpinbox(integerType:bool=false,allowGreaterLesser:bool=true,value:float=0)->SpinBox:
	var newSpinbox:=SpinBox.new() as SpinBox
	if integerType:
		newSpinbox.step=1
		newSpinbox.value=int(value)
	else:
		newSpinbox.step=0.1
		newSpinbox.value=value
	
	newSpinbox.value=value
	newSpinbox.allow_greater=allowGreaterLesser
	newSpinbox.allow_lesser=allowGreaterLesser
	
	newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
	return newSpinbox

func _SpinboxSet(newSpinbox:SpinBox,integerType:bool=false,allowGreaterLesser:bool=true,value:float=0)->void:
	if integerType:
		newSpinbox.step=1
		newSpinbox.value=int(value)
	else:
		newSpinbox.step=0.1
		newSpinbox.value=value
	
	newSpinbox.value=value
	newSpinbox.allow_greater=allowGreaterLesser
	newSpinbox.allow_lesser=allowGreaterLesser
	
	newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)

func _generateNewTextEdit(placeHolder:String=". . .")->TextEdit:
	var newTextEdit=TextEdit.new() as TextEdit
	newTextEdit.set_placeholder(placeHolder)
	newTextEdit.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	newTextEdit.scroll_fit_content_height=true
	#newTextEdit.custom_minimum_size=Vector2(64,32)
	return newTextEdit

func _generateNewDataGridColumn(placeHolder:String=". . .")->TextEdit:
	var newTextEdit=TextEdit.new() as TextEdit
	newTextEdit.set_placeholder(placeHolder)
	newTextEdit.editable=false
	newTextEdit.emoji_menu_enabled=false
	newTextEdit.selecting_enabled=false
	newTextEdit.drag_and_drop_selection_enabled=false
	newTextEdit.virtual_keyboard_enabled=false
	newTextEdit.scroll_fit_content_height=true
	newTextEdit.scroll_fit_content_width=true
	newTextEdit.custom_minimum_size=Vector2(32,32)
	newTextEdit.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	newTextEdit.size_flags_vertical=Control.SIZE_SHRINK_BEGIN
	#newTextEdit.custom_minimum_size=Vector2(64,32)
	return newTextEdit

func _generatedNewCheckButton(showText:bool=false)->CheckButton:
	var newCheckButton=CheckButton.new() as CheckButton
	newCheckButton.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	if showText:newCheckButton.text="true/false:"
	return newCheckButton

func _tweener(objek:Object,properti:NodePath,finalVal:Variant,durasi:float)->void:
	var tween:=get_tree().create_tween()
	tween.tween_property(objek,properti,finalVal,durasi)
