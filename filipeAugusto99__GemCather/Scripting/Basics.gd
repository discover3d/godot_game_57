@tool

extends EditorScript

func _run() -> void:
	var gandalf_name: String = 'Gandalf'
	var gandalf_race: String = 'Wizard'
	var gandalf_favorite_weapon: String = 'Wand'
		
	var legolas_name: String = 'Legolas'
	var legolas_race: String = 'elf'
	var legolas_favorite_weapon: String = 'Bow'
	
	var gandalf_string = 'Nome: %s - Raça: %s - Arma: %s' % [
		gandalf_name,
		gandalf_race,
		gandalf_favorite_weapon
	]
	
	var legolas_string = 'Nome: %s - Raça: %s - Arma: %s' % [
		legolas_name,
		legolas_race,
		legolas_favorite_weapon
	]
	
	print(gandalf_string)
	print(legolas_string)
