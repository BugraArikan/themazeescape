extends Node3D
class_name Fist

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


	if Input.is_action_pressed("sprint"):
		gunSprite.play("run")
		await gunSprite.animation_finished
		gunSprite.play("idle")




