extends Node2D

@export var total_tasks_required: int = 3
var tasks_completed: int = 0

@onready var exit_door: StaticBody2D = $ExitDoor

func complete_task() -> void:
 tasks_completed += 1
 print("Task completed: ", tasks_completed, "/", total_tasks_required)
 
 if tasks_completed >= total_tasks_required:
  if exit_door and exit_door.has_method("unlock_door"):
   exit_door.unlock_door()
