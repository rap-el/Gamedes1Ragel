extends Node2D

func _ready():
	# Start position and size
	position = Vector2(75, 45)
	scale = Vector2(0.5, 0.7)   # 👈 bigger book (3x)

func _process(delta):
	# Move diagonally (-x, +y)
	position += Vector2(-0.5, 0.50) * 60 * delta
	
	# Rotate steadily
	rotation += 0.5 * 4 * delta
