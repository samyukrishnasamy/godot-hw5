class_name Player extends CharacterBody2D

var move_speed : float = 1000.5


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var direction : Vector2 = Vector2.ZERO
	direction.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	direction.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	
	velocity = direction * move_speed

	pass
	
func _physics_process(delta: float) -> void:
	move_and_slide()
	
	var screen_size = get_viewport_rect().size

	if position.x < 0:
		position.x = 0
		velocity.x *= -1
	elif position.x > screen_size.x:
		position.x = screen_size.x
		velocity.x *= -1

	if position.y < 0:
		position.y = 0
		velocity.y *= -1
	elif position.y > screen_size.y:
		position.y = screen_size.y
		velocity.y *= -1
	
