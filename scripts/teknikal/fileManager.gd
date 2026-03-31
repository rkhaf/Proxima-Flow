extends Node

var jsonPath:String="res://scripts/teknikal/testJson.json"

var sampleData:Dictionary={
	"nama":"jamal",
	"umur":20
}

var formatJson = {
	"nodes": [
		{
			"id": 1,
			"type": "PRINT_NODE",
			"category": "OUTPUT_NODES",
			"position": [300, 200],
			"data": {
				"value": "Hello World"
			}
		},
		{
			"id": 2,
			"type": "PLUS_NODE",
			"category": "ARITHMETIC_OPERATORS",
			"position": [100, 200],
			"data": {
				"selectedOption":RecognizedNodes.enumBasicDataType.Integer,
				"a":12,
				"b":23
			}
		},
		{
			"id": 3,
			"type": "EQUAL_NODE",
			"category": "COMPARATOR",
			"position": [100, 200],
			"data": {
				"a":12,
				"b":32
			}
		},
		{
			"id": 4,
			"type": "ROW_ADD_NODE",
			"category": "MATRIX_OPERATORS",
			"position": [100, 200],
			"data": {
				"r1":1,
				"minMode":false,
				"constanta":3,
				"r2":3
			}
		},
		{
			"id": 5,
			"type": "START_NODE",
			"category": "FLOW_CONTROL",
			"position": [100, 200],
			"data": {}
		},
		{
			"id": 6,
			"type": "BRANCH_NODE",
			"category": "FLOW_CONTROL",
			"position": [100, 200],
			"data": {
				"condition":false
			}
		},
		{
			"id": 7,
			"type": "STR_NODE",
			"category": "CONVERTER",
			"position": [100, 200],
			"data": {
				"selectedOption":RecognizedNodes.enumBasicDataType.Integer
			}
		},
		{
			"id": 8,
			"type": "START_NODE",
			"category": "FLOW_CONTROL",
			"position": [100, 200],
			"data": {}
		},
		{
			"id": 9,
			"type": "GET_VARIABLE_NODE",
			"category": "VARIABLE_GETSET",
			"position": [100, 200],
			"data": {
				"variable":variablePanel
			}
		},
		{
			"id": 10,
			"type": "DATA_GRID_PREVIEW_NODE",
			"category": "OUTPUT_NODES",
			"position": [100, 200],
			"data": {}
		},
		{
			"id": 11,
			"type": "AND_NODE",
			"category": "LOGICAL_OPERATORS",
			"position": [100, 200],
			"data": {
				"a":true,
				"b":false
			}
		},
	],

	"connections": [
		{
			"from": 2,
			"from_port": 0,
			"to": 1,
			"to_port": 0
		}
	]
}

func _ready() -> void:
	#_test_write_json()
	#_test_load_json()
	pass




#================================TESTING
func _test_load_json()->void:
	var file=FileAccess.open(jsonPath,FileAccess.ModeFlags.READ)
	assert(file.file_exists(jsonPath),"filenya gaada")
	var json=file.get_as_text()
	var jsonObject=JSON.new()
	jsonObject.parse(json)
	print(str(jsonObject.data))

func _test_write_json()->void:
	#if FileAccess.file_exists(jsonPath):
	var file=FileAccess.open(jsonPath,FileAccess.ModeFlags.WRITE)
	if file:
		var jsonText=JSON.stringify(sampleData,"\t")
		file.store_string(jsonText)
