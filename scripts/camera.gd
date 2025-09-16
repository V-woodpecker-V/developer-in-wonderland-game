class_name Camera extends Camera2D

@export var cam_speed: float = 5.0
@export var zoom_speed: float = 0.1
@export var min_zoom: float = 0.1
@export var smoothing_quickness = 10.0

var _target_pos: Vector2
var _target_zoom: Vector2

func _ready() -> void:
	_target_pos = position
	_target_zoom = zoom

func _process(delta: float) -> void:
	zoom = zoom.lerp(_target_zoom, smoothing_quickness * delta)
	var zoom_koeficient := 1/zoom.x # we scale uniformly
	_target_pos += Input.get_vector("left", "right", "up", "down") * cam_speed * zoom_koeficient
	position = position.lerp(_target_pos, smoothing_quickness * delta)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			_target_zoom += Vector2(zoom_speed, zoom_speed)
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			_target_zoom = Vector2(
				max(_target_zoom.x - zoom_speed, min_zoom),
				max(_target_zoom.y - zoom_speed, min_zoom),
			)
