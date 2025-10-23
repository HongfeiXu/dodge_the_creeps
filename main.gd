extends Node
class_name Main

@export var mob_scene: PackedScene

# Mob spawn configuration
const MIN_MOB_SPEED: float = 150.0
const MAX_MOB_SPEED: float = 250.0
const MOB_DIRECTION_VARIANCE: float = PI / 4  # ±45 degrees

var score: int = 0


func game_over() -> void:
	$ScoreTimer.stop()
	$MobTimer.stop()
	
	$HUD.show_game_over()
	
	$DeathSound.play()

func new_game() -> void:
	get_tree().call_group("mobs", "queue_free")
	
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	
	$Music.play()

func _on_player_hit() -> void:
	game_over()

func _on_mob_timer_timeout() -> void:
	# Create a new instance of the Mob scene.
	var mob: Node = mob_scene.instantiate()
	# Spawn the mob by adding it to the Main scene.
	add_child(mob)
	
	# Choose a random location on Path2D.
	var mob_spawn_location: PathFollow2D = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	
	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position
	
	# Set the mob's direction perpendicular to the path direction.
	var direction: float = mob_spawn_location.rotation + PI / 2
	direction += randf_range(-MOB_DIRECTION_VARIANCE, MOB_DIRECTION_VARIANCE)
	mob.rotation = direction
	
	# Choose the velocity for the mob.
	var velocity: Vector2 = Vector2(randf_range(MIN_MOB_SPEED, MAX_MOB_SPEED), 0.0)
	mob.linear_velocity = velocity.rotated(direction)

func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()
