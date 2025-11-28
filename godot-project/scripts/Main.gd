extends Node2D

@onready var player: CharacterBody2D = $Player
@onready var ui: Control = $UI
@onready var score_label: Label = $UI/ScoreLabel
@onready var health_label: Label = $UI/HealthLabel
@onready var seeds_label: Label = $UI/SeedsLabel
@onready var wave_timer: Timer = $WaveTimer

var wave_offset: float = 0.0

func _ready():
	# Connect global signals
	Global.seed_collected.connect(_on_seed_collected)
	Global.health_changed.connect(_on_health_changed)
	Global.game_won.connect(_on_game_won)
	Global.game_lost.connect(_on_game_lost)
	
	# Update UI
	update_ui()
	
	# Start wave animation
	wave_timer.timeout.connect(_on_wave_timer)

func _process(delta):
	# Animate cosmic waves
	wave_offset += delta * 0.5
	$CosmicWaves.material.set_shader_parameter("wave_offset", wave_offset)

func _on_wave_timer():
	# Trigger random weather events
	var weather_event = randi() % 3
	match weather_event:
		0:
			trigger_solar_flare()
		1:
			trigger_void_turbulence()
		2:
			trigger_cosmic_wind()

func trigger_solar_flare():
	print("Solar flare activated!")
	# Create visual effect
	var flare = $WeatherEffects/SolarFlare
	flare.visible = true
	flare.modulate = Color.YELLOW
	flare.modulate.a = 0.3
	var tween = create_tween()
	tween.tween_property(flare, "modulate:a", 0.0, 2.0)
	tween.tween_callback(func(): flare.visible = false)

func trigger_void_turbulence():
	print("Void turbulence detected!")
	# Shake the screen
	var tween = create_tween()
	tween.tween_property(self, "position", Vector2(5, 0), 0.1)
	tween.tween_property(self, "position", Vector2(-5, 0), 0.1)
	tween.tween_property(self, "position", Vector2(0, 0), 0.1)

func trigger_cosmic_wind():
	print("Cosmic wind blowing!")
	# Push player slightly
	if player:
		player.velocity.x += randf_range(-50, 50)

func update_ui():
	score_label.text = "Score: %d" % Global.score
	health_label.text = "Health: %d" % Global.player_health
	seeds_label.text = "Seeds: %d/%d" % [Global.seeds_collected, Global.MAX_SEEDS]

func _on_seed_collected(count: int):
	update_ui()

func _on_health_changed(new_health: int):
	update_ui()

func _on_game_won():
	get_tree().change_scene_to_file("res://scenes/VictoryScreen.tscn")

func _on_game_lost():
	get_tree().change_scene_to_file("res://scenes/DefeatScreen.tscn")