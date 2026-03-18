extends PanelContainer
class_name PrintingModule

#@onready var label: Label = $PanelContainer/MarginContainer/ScrollContainer/Label
@onready var label: RichTextLabel = $MarginContainer2/VBoxContainer/MarginContainer/PanelContainer/label
@onready var close: Button = $MarginContainer2/VBoxContainer/HBoxContainer/close

var resizing = false
var resize_mode = ""

var start_mouse = Vector2.ZERO
var start_size = Vector2.ZERO
var start_position = Vector2.ZERO

var margin = 6 # area sensitif pinggir

func _clearLog()->void:
	label.text=""
	
func _addLog(text:String)->void:
	if !self.visible:self.show()
	label.text+=text+"\n"

func _addLogSystem(text:String)->void:
	if !self.visible:self.show()
	label.text+="[color=yellow][SYSTEM LOG] [/color]"+text+"\n"
	pass

#func _on_close_requested() -> void:
	#self.hide()
	#label.text=""


func _on_close_button_down() -> void:
	self.hide()
	label.text=""
	pass # Replace with function body.


func _on_margin_container_2_gui_input(event: InputEvent) -> void:
	var local_pos = get_local_mouse_position()

	var on_left   = local_pos.x <= margin
	var on_right  = local_pos.x >= size.x - margin
	var on_top    = local_pos.y <= margin
	var on_bottom = local_pos.y >= size.y - margin

	# =====================
	# DETEKSI CURSOR
	# =====================
	if not resizing:
		if on_right and on_bottom:
			mouse_default_cursor_shape = Control.CURSOR_FDIAGSIZE
		elif on_left and on_top:
			mouse_default_cursor_shape = Control.CURSOR_FDIAGSIZE
		elif on_left and on_bottom:
			mouse_default_cursor_shape = Control.CURSOR_BDIAGSIZE
		elif on_right and on_top:
			mouse_default_cursor_shape = Control.CURSOR_BDIAGSIZE
		elif on_right or on_left:
			mouse_default_cursor_shape = Control.CURSOR_HSIZE
		elif on_top or on_bottom:
			mouse_default_cursor_shape = Control.CURSOR_VSIZE
		else:
			mouse_default_cursor_shape = Control.CURSOR_ARROW

	# =====================
	# START RESIZE
	# =====================
	if event is InputEventMouseButton and event.pressed:
		resizing = true
		start_mouse = event.global_position
		start_size = size
		start_position = position

		resize_mode = ""
		if on_left: resize_mode += "l"
		if on_right: resize_mode += "r"
		if on_top: resize_mode += "t"
		if on_bottom: resize_mode += "b"

	# =====================
	# STOP RESIZE
	# =====================
	if event is InputEventMouseButton and not event.pressed:
		resizing = false

	# =====================
	# RESIZING PROCESS
	# =====================
	if event is InputEventMouseMotion and resizing:
		var delta = event.global_position - start_mouse

		var new_size = start_size
		var new_position = start_position

		if "r" in resize_mode:
			new_size.x = start_size.x + delta.x

		if "l" in resize_mode:
			new_size.x = start_size.x - delta.x
			new_position.x = start_position.x + delta.x

		if "b" in resize_mode:
			new_size.y = start_size.y + delta.y

		if "t" in resize_mode:
			new_size.y = start_size.y - delta.y
			new_position.y = start_position.y + delta.y

		# biar gak minus / terlalu kecil
		new_size.x = max(new_size.x, 50)
		new_size.y = max(new_size.y, 50)

		size = new_size
		position = new_position
			
	pass # Replace with function body.
