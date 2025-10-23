extends CanvasLayer
class_name Hud

signal start_game # Notifies Main to start the game


func show_message(text: String) -> void:
	$Message.text = text
	$Message.show()
	$MessageTimer.start()

func _on_message_timer_timeout() -> void:
	$Message.hide()

func show_game_over() -> void:
	show_message("Game Over")
	# Wait until the message has finished displaying
	await $MessageTimer.timeout

	$ScoreLabel.hide()
	
	$Message.text = "Dodge the Creeps!"
	$Message.show()
	# Make a one-shot timer and wait for it to finish
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()

func update_score(score: int) -> void:
	$ScoreLabel.text = str(score)

func _on_start_button_pressed() -> void:
	$StartButton.hide()
	start_game.emit()
	
	$ScoreLabel.show()
