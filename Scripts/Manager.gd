extends Node

var Lv = 1
var Points = 0
var Speed = 300
var bulletspeed = 1000
var BulletPierce = 1
#How long between each shot in seconds
var attackspeed = .5
#Keeps track of if it's the first time playing
var first = true
var Highscore = 0
var Wave = 0

func SceneChange(Scene):
	if Scene == "Game":
		get_tree().change_scene_to_file("res://Scenes/game.tscn")
	elif Scene == "Lore":
		get_tree().change_scene_to_file("res://Scenes/lore.tscn")
	elif Scene == "Menu":
		get_tree().change_scene_to_file("res://Scenes/menu.tscn")
	elif Scene == "Skill":
		get_tree().change_scene_to_file("res://Scenes/skills.tscn")
	elif Scene == "End":
		get_tree().change_scene_to_file("res://Scenes/end.tscn")
