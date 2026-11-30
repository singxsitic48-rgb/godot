extends CanvasLayer

signal start_game

func update_score(v) :
	$MarginContainer/Score.text = str(v)

func update_timer(v) :
	$MarginContainer/Time.text = str(v)
	# [업그레이드 5] 남은 시간이 5초 이하이면 빨간색, 아니면 흰색
	if v <= 5:
		$MarginContainer/Time.modulate = Color.RED
	else:
		$MarginContainer/Time.modulate = Color.WHITE

func show_message(t) :
	$Message.text = t
	$Message.show()
	$Timer.start()


func _on_timer_timeout() -> void:
	$Message.hide()


func _on_start_pressed() -> void:
	$Start.hide()
	$Message.hide()
	$Record.hide()
	start_game.emit()

func show_game_over(score):
	show_message("Game Over")
	# [업그레이드 4] Game Over 밑에 이번 판 기록 표시
	$Record.text = "Score: " + str(score)
	$Record.show()
	await $Timer.timeout
	$Start.show()
	$Message.text = "Coin Dash!"
	$Message.show()
