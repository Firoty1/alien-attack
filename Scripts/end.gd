extends Control

func _ready():
	$Points.text = "Points: " + str(Manager.Points)
	if Manager.Points > Manager.Highscore:
		Manager.Highscore = Manager.Points
	$Highscore.text = "Highscore: " + str(Manager.Highscore)
	


func _on_button_pressed():
	Manager.first = false
	Manager.Points = 0
	Manager.SceneChange("Menu")
