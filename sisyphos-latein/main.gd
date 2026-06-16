extends Node3D

func _on_dialog_body_1_body_entered(_body: CharacterBody3D) -> void:
	$DialogBody1.queue_free()


func _on_dialog_body_2_body_entered(_body: CharacterBody3D) -> void:
	$DialogBody2.queue_free()
