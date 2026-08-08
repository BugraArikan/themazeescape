extends CharacterBody3D

var speed 
var gravity = 12.0 

@onready var head = $Head
@onready var camera = $Head/Camera3D

const walkSpeed = 5.0
const sprintSpeed = 10.0
const jumpVelocity = 4.5
const sensitivity = 0.004

@onready var shotgun = load("res://scenes/shotgun.tscn")
@onready var fist = load("res://scenes/fist.tscn")
var currentGun = 0
@onready var carriedGuns = [fist, shotgun]

const BobFreq = 1
const BobAmp = 0.15
var tBob = 0.0

const BaseFOV = 75.0
const FovChange = 1.5

func changeGun(gun):
	$Head/Camera3D/Gun.get_child(0).queue_free()
	var newGun = carriedGuns[gun].instantiate()
	$Head/Camera3D/Gun.add_child(newGun)
	PlayerStats.currentGun = newGun.name
	print(newGun)



func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * sensitivity)
		camera.rotate_x(-event.relative.y * sensitivity)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-40), deg_to_rad(60))

func _physics_process(delta: float): 
	if not is_on_floor():
		velocity.y -= gravity * delta 
	
	if Input.is_action_just_pressed("jump") and is_on_floor(): 
		velocity.y = jumpVelocity

	if Input.is_action_pressed("sprint"): 
		speed = sprintSpeed
	
	var inputDir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (head.transform.basis * Vector3(inputDir.x, 0.0, inputDir.y)).normalized()
	if is_on_floor():
		if direction:
			velocity.x = direction.x * walkSpeed
			velocity.z = direction.z * walkSpeed
		else:
			velocity.x = lerp(velocity.x, direction.x * walkSpeed, delta * 7.0)
			velocity.z = lerp(velocity.z, direction.z * walkSpeed, delta * 7.0)
	else:
		velocity.x = lerp(velocity.x, direction.x * walkSpeed, delta * 3.0)
		velocity.z = lerp(velocity.z, direction.z * walkSpeed, delta * 3.0)
	
	if Input.is_action_pressed("sprint"):
		if PlayerStats.currentGun == "fist":
			velocity.x = direction.x * sprintSpeed
			velocity.z = direction.z * sprintSpeed
	
	tBob += delta * velocity.length() * float(is_on_floor())
	camera.transform.origin = headBob(tBob)
	
	var velocityClamped = clamp(velocity.length(), 0.5, sprintSpeed * 2)
	var targetFov = BaseFOV + FovChange * velocityClamped
	camera.fov = lerp(camera.fov, targetFov, delta * 8.0)
	
	move_and_slide()
	
func headBob(time: float) -> Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * BobFreq) * BobAmp
	pos.x = cos(time * BobFreq / 2) * BobAmp
	return pos
