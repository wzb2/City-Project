extends CanvasLayer

@export var player: Player
@export var menu: Menu

var dragging_speed_bar: bool = false

func _ready() -> void:
	%SpeedBar.min_value = Player.MIN_MOVE_SPEED
	%SpeedBar.max_value = Player.MAX_MOVE_SPEED

func _process(delta: float) -> void:
	%SpeedBar.value = player.move_speed
	

func _input(event: InputEvent) -> void:
	if event is InputEventScreenDrag:
		if dragging_speed_bar:
			var shape: RectangleShape2D = %SpeedBarButton.shape
			var local_event_pos: Vector2 = %SpeedBarButton.to_local(event.position)
			if shape.get_rect().has_point(local_event_pos):
				print(local_event_pos)
				player.move_speed = Player.MIN_MOVE_SPEED + ((local_event_pos.x + shape.size.x * 0.5) / shape.size.x) * (Player.MAX_MOVE_SPEED - Player.MIN_MOVE_SPEED)


func _on_touch_screen_button_pressed() -> void:
	dragging_speed_bar = true

func _on_touch_screen_button_released() -> void:
	dragging_speed_bar = false


func _on_menu_button_pressed() -> void:
	menu.show()
