class_name Board extends Node2D

@export var cell_scene: PackedScene

const CYCLE_LENGTH_S: float = 0.2
var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	timer.autostart = true
	timer.one_shot = false
	timer.wait_time = CYCLE_LENGTH_S
	timer.timeout.connect(_on_tick)
	add_child(timer)
	
var was_paused_by_mouse := false
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("play_pause"):
		Globals.is_paused = !Globals.is_paused
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if not Globals.is_paused:
			Globals.is_paused = true
			was_paused_by_mouse = true
		_spawn_cell(_get_mouse_world_pos())
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		if not Globals.is_paused:
			Globals.is_paused = true
			was_paused_by_mouse = true
	else:
		if Globals.is_paused and was_paused_by_mouse:
			Globals.is_paused = false
		was_paused_by_mouse = false
	
func _on_tick() -> void:
	pass # Implement me!

func _get_mouse_world_pos() -> Vector2i:
	var pos := get_global_mouse_position()
	return Vector2i(pos)

func _spawn_cell(pos: Vector2i, alive: bool = true) -> Cell:
	var cell: Cell = cell_scene.instantiate()
	add_child(cell)
	cell.position = pos
	cell.alive = alive
	return cell
