class_name Cell extends Area2D

@export var cell_color: Color = Color.BLACK
@onready var mesh: MeshInstance2D = $MeshInstance2D

var alive: bool = false:
	get : return alive
	set(value):
		if !value:
			cell_color.a = 0.0
		else:
			cell_color.a = 1.0
		set_color(cell_color)
		alive = value
		
func set_color(color: Color) -> void:
	mesh.material = mesh.material.duplicate()
	(mesh.material as ShaderMaterial).set_shader_parameter("color", color)

func _ready() -> void:
	set_color(cell_color)

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.is_pressed():
			queue_free()
