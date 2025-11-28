extends Node

signal seed_collected(count: int)
signal health_changed(new_health: int)
signal game_won
signal game_lost

var score: int = 0
var seeds_collected: int = 0
var player_health: int = 100
const MAX_SEEDS: int = 10

func add_score(points: int):
	score += points

func collect_seed():
	seeds_collected += 1
	add_score(50)
	seed_collected.emit(seeds_collected)
	if seeds_collected >= MAX_SEEDS:
		game_won.emit()

func take_damage(damage: int):
	player_health -= damage
	player_health = max(0, player_health)
	health_changed.emit(player_health)
	if player_health <= 0:
		game_lost.emit()

func reset_game():
	score = 0
	seeds_collected = 0
	player_health = 100