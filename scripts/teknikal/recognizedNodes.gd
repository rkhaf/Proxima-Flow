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

func _nodeCategoriesInit()->void:
	for category in availableNodes.keys():
		#print("Kategori: "+str(category))
		for nodeDict in availableNodes.get(category):
			#var nodeName:String=nodeDict
			#var nodePath:String=availableNodes.get(category).get(nodeDict)
			#nodeCategories[nodeName]=category
			nodeCategories[nodeDict]=category
	pass

func _ready() -> void:
	_nodeCategoriesInit()
	#print("nodeCategories: "+str(nodeCategories))
	#print(str(nodeCategories))

#var dictColorSlot={
	#enumBasicDataType.Integer:Color8(179,165,0),
	#enumBasicDataType.Float:Color8(76,191,0),
	#enumBasicDataType.String:Color8(185,185,255),
	#enumBasicDataType.Boolean:Color8(255,102,134),
	#enumBasicDataType.Array:Color8(66, 184, 131),
	#enumBasicDataType.DataGrid:Color8(255, 184, 131)
#}

var dictColorSlot={
	enumBasicDataType.None:Color8(159,159,159),
	enumBasicDataType.Integer:Color8(88, 156, 255),
	enumBasicDataType.Float:Color8(82, 214, 142),
	enumBasicDataType.String:Color8(200, 140, 255),
	enumBasicDataType.Boolean:Color8(255, 120, 120),
	enumBasicDataType.Array:Color8(66, 184, 131),
	enumBasicDataType.DataGrid:Color8(255, 184, 131)
}

enum enumBasicDataType{None,Integer,Float,String,Boolean,Array,DataGrid}
enum enumBasicDataTypeShort{None,Int,Flt,Str,Bool,Arr,Grid}

#var nodeDict:Dictionary={
	#"start":"res://scenes/nodeScenes/startNode.tscn",
	#"print":"res://scenes/nodeScenes/printNode.tscn",
	#"less than":"res://scenes/nodeScenes/comparator/lessThanNode.tscn",
	#"greater than":"res://scenes/nodeScenes/comparator/greaterThanNode.tscn",
	#"greater or equal":"res://scenes/nodeScenes/comparator/greaterEqualNode.tscn",
	#"less or equal":"res://scenes/nodeScenes/comparator/lessEqualNode.tscn",
	#"equal":"res://scenes/nodeScenes/comparator/equalNode.tscn",
	#"not equal":"res://scenes/nodeScenes/comparator/notEqualNode.tscn"
#}

var nodeCategories:Dictionary={
}

var availableNodes={
	"CONVERTER":{
		"TO_STRING_NODE":"res://scenes/nodeScenes/converter/strNode.tscn"
	},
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
	"MATRIX_OPERATIONS":{
		"ROW_ADD":"res://scenes/nodeScenes/elementaryRowOperations/rowAdd.tscn"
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
