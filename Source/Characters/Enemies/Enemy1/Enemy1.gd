extends Area2D
var is_settled = false
var health = 5
var destination
var speed = 400
var direction
var bullet_1_packet
var is_moving_right = true
var is_all_settled = false
func _ready():
	bullet_1_packet = load("res://Source/Items/Bullet1/Bullet1.tscn")

func move(delta):
	if(is_moving_right):
		position += Vector2.RIGHT * speed * delta
	else:
		position += Vector2.LEFT * speed * delta
func shootBullet1():
	var bullet_1_reference = bullet_1_packet.instantiate()
	bullet_1_reference.direction = "down"
	bullet_1_reference.add_to_group("bullet_1")
	get_node("../../").add_child(bullet_1_reference)
	bullet_1_reference.position = position + Vector2(0, 100)

func _physics_process(delta: float) -> void:
	if(!is_all_settled):
		get_node("start_moving_timer").start()
		is_all_settled = true
	if(!is_settled):
		moveToStartingPosition(delta)
	else:
		move(delta)
	


func moveToStartingPosition(delta):
	direction = (destination - position).normalized()
	var distance = position.distance_to(destination)
	if(distance >10.0):
		position += direction * speed * delta
	else:
		position = destination



func onAreaEntered(area: Area2D) -> void:
	if(area.is_in_group("bullet_1")):
		health -= 1
		get_node("health_bar").value = health
		if(health == 0):
			queue_free()


func onBullet1TimerTimeout() -> void:
	if(is_settled):
		shootBullet1()


func onMoveTimerTimeout() -> void:
	is_moving_right = !is_moving_right 


func startMovingTimerTimeout() -> void:
	is_settled = true
