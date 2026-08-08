extends Node

#Player variable'ları
var health = 100
var maxHealth = 120
var armor = 0
var maxArmor = 100
var gunsCarried = []
var ammoShotgun = 2
var currentGun = "Fist"
var maxAmmoShotgun = 6

func reset():
	health = 100
	maxHealth = 120
	armor = 0 
	maxArmor = 100
	gunsCarried = []
	ammoShotgun = 5
	currentGun = "Fist"

func takeDamage(amount):
	var hp = amount
	if amount > armor:
		amount = amount - armor
		armor = 0
	else:
		changeArmor(-amount)
		return
	changeHealth(-amount)

func changeHealth(amount):
	health += amount
	health = clamp(health, 0, maxHealth)

func changeArmor(amount):
	armor += amount
	armor = clamp(armor, 0, maxArmor)

func changeShotgunAmmo(amount):
	ammoShotgun += amount
	ammoShotgun = clamp(ammoShotgun, 0, maxAmmoShotgun)

func getShotgunAmmo():
	return str(ammoShotgun)

func getHealth():
	return str(health)

func getArmor():
	return str(armor)







