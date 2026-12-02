extends CharacterBody2D

@export var bounce_velocity: float = 500.0
@export var gravity: float = 1200.0
@export var horizontal_speed: float = 250.0

func _physics_process(delta: float) -> void:
	#apply gravity 
	velocity.y += gravity * delta
	
	#horizontal movement
	var direction := Input.get_axis("left", "right")
	velocity.x = direction * horizontal_speed
	
	#moving the player
	move_and_slide()
	
	#bouncing when landing on anything
	if is_on_floor():
		velocity.y = -bounce_velocity
