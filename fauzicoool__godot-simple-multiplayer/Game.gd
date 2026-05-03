extends Node2D

var player = preload("res://player.tscn")

onready var spawn_point = $spawn_point
onready var ui = $ui/ui
onready var players_container = $players_container
onready var ip_address = $ui/ip_address
onready var ui_controller = $ui/ui_controller
onready var line_edit_ip = $ui/ui/CenterContainer/VBoxContainer/line_edit_ip


var server = null
var client = null
var ip=""
var port=7080


func _ready():
	get_tree().connect("network_peer_connected", self, "_on_player_connect")
	get_tree().connect("network_peer_disconnected", self, "_on_player_disconnect")
	get_tree().connect("connected_to_server", self, "_connected_to_server")
	get_tree().connect("server_disconnected", self, "_server_disconnected")
	
	if OS.get_name()=="Android":
		ip_address.text = str(IP.get_local_addresses()[3])
		ui_controller.show()
	else:
		ui_controller.hide()
		ip_address.text = str(IP.get_local_addresses()[0])
	
func _on_player_connect(sid):
	print("Player "+str(sid)+" has joined")
	_create_player(sid)
	
func _on_player_disconnect(sid):
	print("Player "+str(sid)+" has leave")
	if players_container.has_node(str(sid)):
		players_container.get_node(str(sid)).queue_free()
	
func _connected_to_server():
	yield(get_tree().create_timer(0.1),"timeout")
	_create_player(get_tree().get_network_unique_id())

func _server_disconnected():
	get_tree().reload_current_scene()

func _on_host_pressed():
	server = NetworkedMultiplayerENet.new()
	server.create_server(port, 3)
	get_tree().network_peer=server
	print("Server created")
	_create_player(get_tree().get_network_unique_id())
	ui.hide()


func _on_join_pressed():
	client = NetworkedMultiplayerENet.new()
	client.create_client(line_edit_ip.text, port)
	get_tree().network_peer=client
	ui.hide()

func _create_player(sid):
	var players=player.instance()
	var spwnpoint=spawn_point.get_children()
	if spwnpoint.size()>0:
		var randspawn= spwnpoint[randi() % spwnpoint.size()]
		players.position = randspawn.global_position
	players_container.add_child(players)
	players.name=str(sid)
	players.set_network_master(sid)
		
