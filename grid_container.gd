extends GridContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	resized.connect(queue_redraw)
	pass # Replace with function body.

func _draw() -> void:
	var w = size.x / 3.0
	var h = size.y / 3.0
	for i in [1,2]:
		draw_line(Vector2(i * w, 0), Vector2(i * w, size.y), Color.WHITE, 2.0)
		draw_line(Vector2(0, i * h), Vector2(size.x, i * h), Color.WHITE, 2.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
