extends Area2D
class_name Player

signal hit


@export var speed: int = 400
var screen_size: Vector2 = Vector2.ZERO


func _ready() -> void:
	hide() # Hide by default
	
	screen_size = get_viewport_rect().size
	$CollisionShape2D.disabled = true # Disable collision shape to prevent hits.
	#start(screen_size / 2) # Start the player in the center of the screen.

func _process(delta: float) -> void:
	# Get input.
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1

	# Move player
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()

	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	# Update animation
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0
		$AnimatedSprite2D.flip_h = false		


func _on_body_entered(_body: Node2D) -> void:
	# Collision callback function
	print("player hit by %s" % _body.name)
	hide() # Player disappears after being hit.
	hit.emit()
	# Must be deferred as we can't change physics properties on a physics callback.
	$CollisionShape2D.set_deferred("disabled", true) # Disable collision shape to prevent further hits.

func start(pos: Vector2) -> void:
	print("player start at %s" % pos)
	position = pos
	show() # Show the player.
	$CollisionShape2D.disabled = false # Enable collision shape to allow hits.

	# Reset animation state
	$AnimatedSprite2D.animation = "up"
	$AnimatedSprite2D.flip_v = false
	$AnimatedSprite2D.flip_h = false
