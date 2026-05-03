extends Node2D

var csempe = preload("res://Scenes/csempe.tscn")

func _ready():
	make_playground(7,6)


func make_playground (col, row):
	for c in col:
		for r in row:
			var csempe_instance = csempe.instantiate()
			csempe_instance.global_position.x=c*50;
			csempe_instance.global_position.y=r*50;
			csempe_instance.name="Csempe"+str(c)+"_"+str(r)
			add_child(csempe_instance)
