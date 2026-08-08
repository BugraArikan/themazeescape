extends Node3D
class_name Shotgun

var cameraHolder: Camera3D

var mouseMov
var swayTreshold = 1
var swayLerp = 0.3

@export var swayLeft: Vector2
@export var swayRight: Vector2
@export var swayNormal: Vector2

var surfaceDirectionUP = Vector3(0,1,0)
var surfaceDirectionDown = Vector3(0,-1,0)

@onready var rayCast = $GunRays/RayCast3D
@onready var gunSprite = $gunLayer/gunControl/gunSprite
@onready var gunRays = $GunRays.get_children()

@export var damage := 6
var canShoot = true

func _input(event):
	if event is InputEventMouseMotion:
		mouseMov = -event.relative.x

func _process(delta):
	
	if Input.is_action_just_pressed("shoot") and canShoot and PlayerStats.ammoShotgun > 0:
		PlayerStats.ammoShotgun -= 1
		$gunLayer/gunControl/gunSprite/muzzleFlash.visible = false
		#$gunLayer/gunControl/gunSprite/muzzleFlash/AnimationPlayer.play("idle")
		gunSprite.play("hit")
		canShoot = false
		await gunSprite.animation_finished
		$gunLayer/gunControl/gunSprite/muzzleFlash.visible = false
		gunSprite.play("idle")
		canShoot = true



