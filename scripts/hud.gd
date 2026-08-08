extends CanvasLayer

@onready var hp = $hp
@onready var ammo = $ammo

func _ready():
	hp.text = PlayerStats.getHealth()
	ammo.text = PlayerStats.getShotgunAmmo()

func updateAmmo():
	ammo.text = PlayerStats.getShotgunAmmo()

func updateHealth():
	hp.text = PlayerStats.getHealth()

func _process(delta):
	updateAmmo()
	updateHealth()
