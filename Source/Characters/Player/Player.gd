extends Area2D

var speed = 400
var bullet_1_packet
var is_bullet_1_ready = true
var health = 5
var direction = Vector2(0,0)
func _ready():
	bullet_1_packet = load("res://Source/Items/Bullet1/Bullet1.tscn")
	
func move(delta):
	direction = Vector2(0,0)
	if(Input.is_action_pressed("up")):
		direction.y = -1
	if(Input.is_action_pressed("down")):
		direction.y = 1
	if(Input.is_action_pressed("left")):
		direction.x = -1
	if(Input.is_action_pressed("right")):
		direction.x = 1

	position += direction.normalized() * speed * delta

func _physics_process(delta: float) -> void:
	move(delta)
func onAreaEntered(_area: Area2D) -> void:
	health -=1
	get_node("health_bar").value = health
	if(health ==0):
		var scene = get_node("../scenes").get_children()
		for child in scene:
			child.queue_free()
		health = 5
		get_node("health_bar").value = health
		var scene_1 = load("res://Source/Scenes/Level1/SLevel1.tscn").instantiate()
		get_node("../scenes").add_child(scene_1)
		

func shootBullet1():
	var bullet_1_reference = bullet_1_packet.instantiate()
	bullet_1_reference.direction = "up"
	bullet_1_reference.add_to_group("bullet_1")
	get_node("../scenes").add_child(bullet_1_reference)
	bullet_1_reference.position = position + Vector2(0, -100)

func _input(_event: InputEvent) -> void:
	if(Input.is_action_pressed("shoot")):
		if(is_bullet_1_ready):
			shootBullet1()
			is_bullet_1_ready = false
			get_node("bullet_1_cooldown").start()



func onBullet1CooldownTimeout() -> void:
	is_bullet_1_ready = true
