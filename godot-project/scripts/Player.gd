extends CharacterBody2D

signal boost_used

const SPEED: float = 150.0
const BOOST_SPEED: float = 300.0
const BOOST_DURATION: float = 2.0

var current_speed: float = SPEED
var is_boosting: bool = false
var boost_time_left: float = 0.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var boost_particles: CPUParticles2D = $BoostParticles

func _ready():
	# Create star-boat appearance
	create_boat_visual()

func _physics_process(delta: float):
	handle_input(delta)
	move_and_slide()
	
	# Update boost
	if is_boosting:
		boost_time_left -= delta
		if boost_time_left <= 0:
			stop_boost()

func handle_input(delta: float):
	var direction := Vector2.ZERO
	
	# Movement controls
	if Input.is_key_pressed(KEY_W):
		direction.y -= 1
	if Input.is_key_pressed(KEY_S):
		direction.y += 1
	if Input.is_key_pressed(KEY_A):
		direction.x -= 1
	if Input.is_key_pressed(KEY_D):
		direction.x += 1
	
	# Normalize diagonal movement
	if direction.length() > 0:
		direction = direction.normalized()
	
	# Apply movement
	velocity = direction * current_speed
	
	# Boost with spacebar
	if Input.is_action_just_pressed("ui_accept") and not is_boosting:
		start_boost()

func start_boost():
	is_boosting = true
	boost_time_left = BOOST_DURATION
	current_speed = BOOST_SPEED
	boost_particles.emitting = true
	boost_used.emit()
	
	# Visual feedback
	sprite.modulate = Color.CYAN
	var tween = create_tween()
	tween.tween_property(sprite, "scale", Vector2(1.2, 1.2), 0.2)
	tween.tween_property(sprite, "scale", Vector2(1.0, 1.0), 0.2)

func stop_boost():
	is_boosting = false
	current_speed = SPEED
	boost_particles.emitting = false
	sprite.modulate = Color.WHITE

func create_boat_visual():
	# Create a star-shaped boat
	var points: PackedVector2Array = []
	for i in range(8):
		var angle = (PI * 2 / 8) * i
		var radius = 20.0 if i % 2 == 0 else 12.0
		points.append(Vector2(cos(angle) * radius, sin(angle) * radius))
	
	# Create polygon shape for collision
	var polygon_shape = ConvexPolygonShape2D.new()
	polygon_shape.points = points
	collision.shape = polygon_shape
	
	# Style the sprite
	sprite.modulate = Color(0.7, 0.5, 1.0, 0.8)