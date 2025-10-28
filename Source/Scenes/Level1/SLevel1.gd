extends Node2D
var player
var enemy_1_packet
var enemy_1 = []
func _ready():
	player = get_node("../../Player")
	player.position = Vector2(960, 1000)
	enemy_1_packet = load("res://Source/Characters/Enemies/Enemy1/Enemy1.tscn")

func spawnEnemy(enemy, destination_pos):
	var enemy_reference = enemy.instantiate()
	enemy_1.append(enemy_reference)
	get_node("characters").add_child(enemy_reference)
	enemy_reference.position = Vector2(960, -300)
	enemy_reference.destination = destination_pos


func onEnemy1Timeout() -> void:
	spawnEnemy(enemy_1_packet, Vector2(500, 150))
	spawnEnemy(enemy_1_packet, Vector2(700, 150))
	spawnEnemy(enemy_1_packet, Vector2(900, 150))
	spawnEnemy(enemy_1_packet, Vector2(1100, 150))
