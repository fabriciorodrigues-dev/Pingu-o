extends Node2D
##lembrete que "@export" só significa que da pra mudar a variável no Inspetor


## criando uma variável que guarda uma cena
@export var ice_scene: PackedScene

## Definem os intervalos mínimos e maximos pro gelo nascer
@export var min_spawn_interval: float = 2.0 ## no mínimo 2 segundos pra nascer
@export var max_spawn_interval: float = 4.0 ## no máximo 4 segundos pra nascer

## @onready significa que a variável será inicializada quando o nó estiver pronto na árvore de cenas
## $SpawnPoint busca o filho chamado SpawnPoint.
## $SpawnTimer busca o filho chamado SpawnTimer.
@onready var spawn_timer: Timer = $SpawnTimer
@onready var spawn_point: Marker2D = $SpawnPoint

## ?
func _ready() -> void:
	spawn_timer.timeout.connect(_spawn_ice)
	_schedule_next_spawn()

## Faz o sorteio do valor do tempo
func _schedule_next_spawn() -> void:
	var interval: float = randf_range(
		min_spawn_interval,
		max_spawn_interval
	)

## spawna o objeto com o valor do sorteio acima
	spawn_timer.start(interval)


## cria o gelo no spawnpoint
func _spawn_ice() -> void:
	if ice_scene == null:
		push_error("Atribua IceObstacle.tscn ao campo Ice Scene.")
		return

	var ice: Area2D = ice_scene.instantiate() as Area2D

	get_parent().add_child(ice)

	ice.global_position = spawn_point.global_position

	_schedule_next_spawn()
