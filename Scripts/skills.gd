extends Control



func _ready():
	SkillManager.SkillPoints += 1
	$Points.text = "Skill Points Remaining: " + str(SkillManager.SkillPoints)
	for i in $Nodes.get_children():
		i.Stat = SkillManager.GetStat(i.SkillName)
		i.Pressed.connect(SkillUnlocked)
	for i in SkillManager.Upgrades:
		for I in $Nodes.get_children():
			if I.SkillName == i:
				I.Unlocked = true
				I.SkillUnlocked.emit()
				I.Level += 1



func SkillUnlocked():
	SkillManager.SkillPoints -= 1
	$Points.text = "Skill Points Remaining: " + str(SkillManager.SkillPoints)


func _on_button_pressed():
	print(SkillManager.Upgrades)
	Manager.SceneChange("Game")
