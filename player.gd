extends CharacterBody2D

# Player speed
var speed = 400

# Reference to the AnimatedSprite2D node
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	# Play the idle animation when the game starts
	sprite.play("idle")

func _physics_process(delta):  # Use physics_process for movement
	# Reset velocity to zero every frame
	velocity = Vector2()

	# Horizontal movement (Left/Right)
	if Input.is_action_pressed("ui_right"):
		velocity.x += 1
		sprite.flip_h = false  # Face right
	elif Input.is_action_pressed("ui_left"):
		velocity.x -= 1
		sprite.flip_h = true   # Face left

	# Vertical movement (Up/Down)
	if Input.is_action_pressed("ui_down"):
		velocity.y += 1
	elif Input.is_action_pressed("ui_up"):
		velocity.y -= 1

	# Normalize the velocity so diagonal speed isn’t faster
	if velocity != Vector2():
		velocity = velocity.normalized() * speed

	# Actually move the player in the scene
	move_and_slide()

	# Set the correct animation
	if velocity != Vector2():  # Player is moving
		if not sprite.is_playing() or sprite.animation != "run":
			sprite.play("run")
	else:  # Idle
		if not sprite.is_playing() or sprite.animation != "idle":
			sprite.play("idle")
