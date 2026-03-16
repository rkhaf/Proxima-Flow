extends Node

#slotType={0:execFlow,1:string,2:boolean,3:float}
#colorSlotCode={red:boolean,blue:string,green:float,yellow:integer}

var sloTypes:Dictionary={
	"execFlow":0,
	"string":1,
	"boolean":2,
	"integer":3,
	"float":4,
	"numerik":5,
}

var dictColorSlot={
	enumBasicDataType.Integer:Color8(179,165,0),
	enumBasicDataType.Float:Color8(76,191,0),
	enumBasicDataType.String:Color8(185,185,255),
	enumBasicDataType.Boolean:Color8(255,102,134),
	enumBasicDataType.Array:Color8(66, 184, 131),
	enumBasicDataType.DataGrid:Color8(255, 184, 131)
}

enum enumBasicDataType{None,Integer,Float,String,Boolean,Array,DataGrid}
enum enumBasicDataTypeShort{None,Int,Flt,Str,Bool,Arr,Grid}

var nodeDict:Dictionary={
	"start":"res://scenes/nodeScenes/startNode.tscn",
	"print":"res://scenes/nodeScenes/printNode.tscn",
	"less than":"res://scenes/nodeScenes/comparator/lessThanNode.tscn",
	"greater than":"res://scenes/nodeScenes/comparator/greaterThanNode.tscn",
	"greater or equal":"res://scenes/nodeScenes/comparator/greaterEqualNode.tscn",
	"less or equal":"res://scenes/nodeScenes/comparator/lessEqualNode.tscn",
	"equal":"res://scenes/nodeScenes/comparator/equalNode.tscn",
	"not equal":"res://scenes/nodeScenes/comparator/notEqualNode.tscn"
}

var availableNodes={
	"ARITHMETIC_OPERATORS":{
		"PLUS_NODE":"res://scenes/nodeScenes/arithmeticOperator/arithmeticPlusNode.tscn",
		"MINUS_NODE":"res://scenes/nodeScenes/arithmeticOperator/arithmeticMinusNode.tscn",
		"MULTIPLY_NODE":"res://scenes/nodeScenes/arithmeticOperator/arithmeticMultiplyNode.tscn",
		"MODULO_NODE":"res://scenes/nodeScenes/arithmeticOperator/arithmeticModuloNode.tscn",
		"DIVIDE_NODE":"res://scenes/nodeScenes/arithmeticOperator/arithmeticDivideNode.tscn"
	},
	"COMPARISON_OPERATORS":{
		"LESS_THAN_NODE":"res://scenes/nodeScenes/comparator/lessThanNode.tscn",
		"GREATER_THAN_NODE":"res://scenes/nodeScenes/comparator/greaterThanNode.tscn",
		"GREATER_EQUAL_NODE":"res://scenes/nodeScenes/comparator/greaterEqualNode.tscn",
		"LESS_EQUAL_NODE":"res://scenes/nodeScenes/comparator/lessEqualNode.tscn",
		"EQUAL_NODE":"res://scenes/nodeScenes/comparator/equalNode.tscn",
		"NOT_EQUAL_NODE":"res://scenes/nodeScenes/comparator/notEqualNode.tscn"
	},
	"LOGICAL_OPERATORS":{
		"AND_NODE":"res://scenes/nodeScenes/logicalOperator/andNode.tscn",
		"OR_NODE":"res://scenes/nodeScenes/logicalOperator/orNode.tscn",
		"NOT_NODE":"res://scenes/nodeScenes/logicalOperator/notNode.tscn"
	},
	"FLOW_CONTROL":{
		"START_NODE":"res://scenes/nodeScenes/flow/startNode.tscn",
		"BRANCH_NODE":"res://scenes/nodeScenes/flow/branchNode.tscn"
	},
	"OUTPUT_NODES":{
		"PRINT_NODE":"res://scenes/nodeScenes/output/printNode.tscn",
		"DATA_GRID_PREVIEW_NODE":"res://scenes/nodeScenes/output/dataGridPreviewNode.tscn"
	}
}

#func _generateNewSpinbox(integerType:bool=false,allowGreaterLesser:bool=true,value:float=0)->SpinBox:
	#var newSpinbox:=SpinBox.new() as SpinBox
	#if integerType:
		#newSpinbox.step=1
		#newSpinbox.value=int(value)
	#else:
		#newSpinbox.step=0.1
		#newSpinbox.value=value
	#
	#newSpinbox.value=value
	#newSpinbox.allow_greater=allowGreaterLesser
	#newSpinbox.allow_lesser=allowGreaterLesser
	#
	#newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
	#return newSpinbox
#
#func _SpinboxSet(newSpinbox:SpinBox,integerType:bool=false,allowGreaterLesser:bool=true,value:float=0)->void:
	#if integerType:
		#newSpinbox.step=1
		#newSpinbox.value=int(value)
	#else:
		#newSpinbox.step=0.1
		#newSpinbox.value=value
	#
	#newSpinbox.value=value
	#newSpinbox.allow_greater=allowGreaterLesser
	#newSpinbox.allow_lesser=allowGreaterLesser
	#
	#newSpinbox.set_h_size_flags(Control.SIZE_EXPAND_FILL)
#
#func _generateNewTextEdit(placeHolder:String=". . .")->TextEdit:
	#var newTextEdit=TextEdit.new() as TextEdit
	#newTextEdit.set_placeholder(placeHolder)
	#newTextEdit.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	#newTextEdit.scroll_fit_content_height=true
	##newTextEdit.custom_minimum_size=Vector2(64,32)
	#return newTextEdit
#
#func _generateNewDataGridColumn(placeHolder:String=". . .")->TextEdit:
	#var newTextEdit=TextEdit.new() as TextEdit
	#newTextEdit.set_placeholder(placeHolder)
	#newTextEdit.editable=false
	#newTextEdit.emoji_menu_enabled=false
	#newTextEdit.selecting_enabled=false
	#newTextEdit.drag_and_drop_selection_enabled=false
	#newTextEdit.virtual_keyboard_enabled=false
	#newTextEdit.scroll_fit_content_height=true
	#newTextEdit.scroll_fit_content_width=true
	#newTextEdit.custom_minimum_size=Vector2(32,32)
	#newTextEdit.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	#newTextEdit.size_flags_vertical=Control.SIZE_SHRINK_BEGIN
	##newTextEdit.custom_minimum_size=Vector2(64,32)
	#return newTextEdit
#
#func _generatedNewCheckButton(showText:bool=false)->CheckButton:
	#var newCheckButton=CheckButton.new() as CheckButton
	#newCheckButton.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	#if showText:newCheckButton.text="true/false:"
	#return newCheckButton
