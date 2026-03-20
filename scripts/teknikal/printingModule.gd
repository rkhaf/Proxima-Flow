extends PanelContainer
class_name PrintingModule

#@onready var label: Label = $PanelContainer/MarginContainer/ScrollContainer/Label
@onready var label: RichTextLabel = $MarginContainer2/VBoxContainer/MarginContainer/PanelContainer/label
@onready var close: Button = $MarginContainer2/VBoxContainer/HBoxContainer/close

var resizing = false
var resize_mode = ""

var dragging = false
#var start_mouse
var start_pos

var temp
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
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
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
			var clamped_delta = min(delta.x, start_size.x - 86)
			new_size.x = start_size.x - clamped_delta
			new_position.x = start_position.x + clamped_delta

		if "b" in resize_mode:
			new_size.y = start_size.y + delta.y

		if "t" in resize_mode:
			var clamped_delta = min(delta.y, start_size.y - 50)
			new_size.y = start_size.y - clamped_delta
			new_position.y = start_position.y + clamped_delta

		# biar gak minus / terlalu kecil
		new_size.x = max(new_size.x, 50)
		new_size.y = max(new_size.y, 50)

		size = new_size
		position = new_position
			
	pass # Replace with function body.

#func _process(delta):
	#print("\n\n\nREAL POS:", global_position)
	#print(str(self))

func _on_h_box_container_gui_input(event: InputEvent) -> void:
	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = event.pressed
		if dragging:
			start_mouse = event.global_position
			start_pos = self.position
			
	elif event is InputEventMouseMotion and dragging:
		print("MASUK MOTION")
		print("BEFORE:", position)
		position += Vector2(50, 0)
		print("AFTER:", position)
			
	#if event is InputEventMouseMotion and dragging:
		#var delta = event.global_position - start_mouse
		##await get_tree().process_frame
		#self.position = start_pos + delta
		
		#temp = start_pos + delta
			#print(self.global_position)
	#print(str(self.position))
	#print(str(temp))
	#print(str(event is InputEventMouseMotion and dragging))
	pass # Replace with function body.
