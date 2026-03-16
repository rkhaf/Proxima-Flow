extends nodeScene

@onready var label=$labelInFlow as Label

@onready var r_1: SpinBox = $container/R1
@onready var operator: Button = $container/operator
@onready var c: SpinBox = $container/C
@onready var r_2: SpinBox = $container/R2

var dataGridInput:Array
var dataGridOutput:Array
var r1:int=1
var operatorMin:bool=false
var constanta:int=1
var r2:int=2

func _eksekusi()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		_blinkSlot(true,self,2,Color.YELLOW,self.get_slot_color_left(2))
		dataGridInput=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()
		_prosesing()
		_blinkSlot(false,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)),2,Color.YELLOW,workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)).get_slot_color_right(2))

	super._eksekusi()

func _return()->Array:
	_refreshSlot()
	#if dataGridOutput.size()>=1:
		#if dataGridOutput is Array[Array] and dataGridOutput[0].size()>=1:
			#return [dataGridOutput]
	return (dataGridOutput)

func _prosesing()->void:
	var rowArr1:Array=dataGridInput[r1-1]
	var rowArr2:Array=dataGridInput[r2-1]
	var tempArr:Array=[]
	
	for indeks in range(len(rowArr1)):
		if operatorMin:tempArr.append(rowArr1[indeks]-(constanta*rowArr2[indeks]))
		else:tempArr.append(rowArr1[indeks]+(constanta*rowArr2[indeks]))
	dataGridOutput=dataGridInput.duplicate()
	#print(str(dataGridOutput))
	dataGridOutput[r1-1]=tempArr

func _refreshSlot()->void:
	if workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1)):
		dataGridInput=workspace._getGraphNode(workspace._getGraphNodeByPort(true,self,1))._return()
		if dataGridInput.size()<=1:
			#if dataGridInput is Array[Array] and dataGridInput[0].size()<=1:
			r_1.max_value=3
			r_2.max_value=3
		else:
			r_1.max_value=dataGridInput.size()
			r_2.max_value=dataGridInput.size()
	else:
		r_1.max_value=3
		r_2.max_value=3
		
	label.text="R%s = R%s %s %sR%s" %[
		str(Tools.getSubscript(r1)),
		str(Tools.getSubscript(r1)),
		str(operator.text),
		str(constanta),
		Tools.getSubscript(r2)
	]

	
func _newConnectionsAdded(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass

func _newConnectionsDisconnected(from_port:int,to_port:int) -> void:
	_refreshSlot()
	pass


func _on_r_1_value_changed(value: float) -> void:
	r1=value
	_refreshSlot()
	pass # Replace with function body.


func _on_operator_toggled(toggled_on: bool) -> void:
	if toggled_on:operator.text="-"
	else:operator.text="+"
	operatorMin=toggled_on
	_refreshSlot()
	pass # Replace with function body.


func _on_c_value_changed(value: float) -> void:
	constanta=value
	print(str(constanta))
	_refreshSlot()
	pass # Replace with function body.


func _on_r_2_value_changed(value: float) -> void:
	r2=value
	_refreshSlot()
	pass # Replace with function body.
