extends Area2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var glow_particles: CPUParticles2D = $GlowParticles

var collected: bool = false
var float_time: float = 0.0

func _ready():
	body_entered.connect(_on_body_entered)
	create_seed_visual()

func _process(delta):
	# Floating animation
	float_time += delta
	position.y += sin(float_time * 2.0) * 0.5
	rotation += delta * 0.5

func _on_body_entered(body):
	if collected:
		return
		
	if body.name == "Player":
		collected = true
		Global.collect_seed()
		
		# Collection effect
		glow_particles.emitting = true
		sprite.visible = false
		collision.disabled = true
		
		# Remove after effect
		await get_tree().create_timer(1.0).timeout
		queue_free()

func create_seed_visual():
	# Create glowing seed appearance
	sprite.modulate = Color(0.8, 1.0, 0.8, 0.9)
	sprite.scale = Vector2(0.8, 0.8)
	
	# Configure glow particles
	glow_particles.emitting = true
	glow_particles.color = Color(0.5, 1.0, 0.5, 0.5)