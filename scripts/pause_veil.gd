extends CanvasLayer

# Shows "Paused" while BootGuard has the tree paused, with a soft click on
# each toggle. It only watches get_tree().paused, so it works in any scene.

@onready var veil: Control = $Veil
@onready var click: AudioStreamPlayer = $Click

var shown := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	veil.visible = false

func _process(_delta: float) -> void:
	var paused := get_tree().paused
	if paused == shown:
		return
	shown = paused
	veil.visible = paused
	click.play()
