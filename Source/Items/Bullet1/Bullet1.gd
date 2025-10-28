extends Area2D

var direction
var speed = 400

func _ready() -> void:
	if(direction == "down"):
		rotation = PI


func _physics_process(delta: float) -> void:
	shoot(delta)

func shoot(delta):
	if(direction == "up"):
		position += Vector2.UP * speed * delta
	else:
		position += Vector2.DOWN * speed * delta
	if(position.y < 0 || position.y > 1080 ):
		queue_free()


func onAreaEntered(_area: Area2D) -> void:
	queue_free()
