extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var detection_area: Area2D = $DetectionArea

const SPEED: float = 80.0
const DAMAGE: int = 20

var player: CharacterBody2D
var patrol_direction: Vector2 = Vector2.RIGHT
var is_chasing: bool = false

func _ready():
	# Find player
	player = get_tree().get_first_node_in_group("player")
	if not player:
		player = get_node("../Player")
	
	detection_area.body_entered.connect(_on_detection)
	create_creature_visual()

func _physics_process(delta):
	if is_chasing and player:
		# Chase player
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * SPEED
	else:
		# Patrol behavior
		velocity = patrol_direction * SPEED
		
		# Random direction change
		if randf() < 0.01:
			patrol_direction = Vector2.RIGHT.rotated(randf() * PI * 2)
	
	move_and_slide()

func _on_detection(body):
	if body.name == "Player":
		is_chasing = true
		# Deal damage on contact
		Global.take_damage(DAMAGE)

func create_creature_visual():
	# Create creature appearance
	sprite.modulate = Color(1.0, 0.3, 0.5, 0.8)
	sprite.scale = Vector2(1.2, 1.2)