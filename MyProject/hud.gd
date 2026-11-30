extends CanvasLayer

signal start_game

func update_score(v) :
	$MarginContainer/Score.text = str(v)

func update_timer(v) :
	$MarginContainer/Time.text = str(v)

func show_message(t) :
	$Message.text = t
	$Message.show()
	$Timer.start()


func _on_timer_timeout() -> void:
	$Message.hide()


func _on_start_pressed() -> void:
	$Start.hide()
	$Message.hide()
	start_game.emit()

func show_game_over():
	show_message("Game Over")
	await $Timer.timeout
	$Start.show()
	$Message.text = "Coin Dash!"
	$Message.show()
