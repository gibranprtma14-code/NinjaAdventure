extends Control


@onready var option_ctrl = $OptionControl
@onready var menu = $VBoxContainer
@onready var exit_panel = $ExitPanel

func _ready() -> void:
	option_ctrl.hide()
	exit_panel.hide()

func _on_close_button_pressed() -> void:
	option_ctrl.hide()
	menu.show()
	$ClickSound.play()

func _on_option_button_pressed() -> void:
	option_ctrl.show()
	menu.hide()
	$ClickSound.play()

func _on_exit_button_pressed() -> void:
	exit_panel.show()
	menu.hide()
	$ClickSound.play()

func _on_confirm_button_pressed() -> void:
	print("You're not allowed to exit")

func _on_cancel_button_pressed() -> void:
	exit_panel.hide()
	menu.show()
	$ClickSound.play()

func _on_button_mouse_entered():
	$HoverSound.play()

func _on_button_clicked():
	$ClickSound.play()
