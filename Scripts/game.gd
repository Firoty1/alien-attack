extends Node2D

const HEART = preload("uid://ce2cmdv2otkuv")
var GhostChance = 5
var AsteroidChance = 85
var RocketChance = 10
var Spawns = 1
const ASTEROID = preload("uid://bu6ktknp000c5")
const ROCKET = preload("uid://balbrxnhhh2xb")
const GHOST = preload("uid://cwi61bq4ian8t")
@onready var Player = $Player
var Wave 


func _ready():
	Manager.Wave += 1
	Wave = Manager.Wave
	AsteroidChance -= 5 * Wave
	RocketChance += 4*Wave
	GhostChance += 1*Wave
	clampi(AsteroidChance,30,85)
	clampi(RocketChance,10,45)
	clampi(GhostChance,5,25)
	if Wave > 11:
		Spawns = Wave - 10
		clampi(Spawns,1,5)
	for i in SkillManager.Lives:
		$CanvasLayer/Hearts.add_child(HEART.instantiate())

func LoseLife():
	$CanvasLayer/Hearts.get_child(0).queue_free()

func _physics_process(delta):
	$CanvasLayer/Timer.text = str(roundi($WaveTimer.time_left))
	$CanvasLayer/Points.text = str(Manager.Points)

func _on_spawn_timer_timeout():
	var SpawnRNG = RandomNumberGenerator.new()
	var Spawn = ["Asteroid", "Rocket", "Ghost"]
	var SpawnChances = [AsteroidChance,RocketChance, GhostChance]
	for i in Spawns:
		var ChosenSpawn = Spawn[SpawnRNG.rand_weighted(SpawnChances)]
		if ChosenSpawn == "Asteroid":
			SpawnAsteroid()
		elif ChosenSpawn == "Rocket":
			SpawnRocket()
		elif ChosenSpawn == "Ghost":
			SpawnGhost()

func SpawnAsteroid():
	$SpawningArea/SpawnPosition.progress_ratio = randf_range(0,1)
	var AsteroidPosition = $SpawningArea/SpawnPosition.position
	var AsteroidDirection = AsteroidPosition.angle_to_point($Player.position) + randf_range(-PI/7,PI/7)
	var Asteroid = ASTEROID.instantiate()
	self.add_child(Asteroid)
	Asteroid.position = AsteroidPosition
	Asteroid.rotation = AsteroidDirection

func SpawnRocket():
	$SpawningArea/SpawnPosition.progress_ratio = randf_range(0,1)
	var AsteroidPosition = $SpawningArea/SpawnPosition.position
	var AsteroidDirection = AsteroidPosition.angle_to_point($Player.position) + randf_range(-PI/3,PI/3)
	var Asteroid = ROCKET.instantiate()
	self.add_child(Asteroid)
	Asteroid.position = AsteroidPosition
	Asteroid.rotation = AsteroidDirection

func SpawnGhost():
	$SpawningArea/SpawnPosition.progress_ratio = randf_range(0,1)
	var GhostPosition = $SpawningArea/SpawnPosition.position
	var Ghost = GHOST.instantiate()
	self.add_child(Ghost)
	Ghost.Player = Player.get_path()
	Ghost.position = GhostPosition

func WaveEnd():
	Manager.SceneChange("Skill")


func _on_audio_stream_player_finished():
	$AudioStreamPlayer.play()
