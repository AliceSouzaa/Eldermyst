
extends CharacterBody2D

const SPEED = 50

func _physics_process(delta: float) -> void:

	var direction := Input.get_vector("Left", "right", "up", "down")

	if Input.is_action_just_pressed("Left") || Input.is_action_just_pressed("right"):
		velocity.y = 0
	elif Input.is_action_just_pressed("up") || Input.is_action_just_pressed("down"):
		velocity.x = 0

	if direction.x != 0:
		direction.y = 0
	elif direction.y != 0:
		direction.x = 0

	direction = direction.normalized()

	velocity = direction * SPEED
	move_and_slide()

	if direction.x > 0:
		$AnimatedSprite2D.flip_h = true
		$AnimatedSprite2D.play("walk_side")
		
	elif direction.x < 0:
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("walk_side")
		
	else: 
		$AnimatedSprite2D.play("idle")
