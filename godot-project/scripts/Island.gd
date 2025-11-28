extends StaticBody2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D

var float_offset: float = 0.0
var base_y: float

func _ready():
	base_y = position.y
	float_offset = randf() * PI * 2
	create_island_visual()

func _process(delta):
	# Gentle floating motion
	float_offset += delta * 0.3
	position.y = base_y + sin(float_offset) * 10.0

func create_island_visual():
	# Create island appearance
	sprite.modulate = Color(0.4, 0.3, 0.6, 0.9)
	sprite.scale = Vector2(2.0, 1.5)