extends Area2D

# cria variável de velocidade que pode ser modificada pela janela Inspector (@export)
@export var speed: float = 400.0
# define qual posição no eixo x o objeto vai sumir se passar dele
@export var despawn_x: float = -100.0

# função que faz objeto se mover
func _physics_process(delta: float) -> void:
	global_position.x -= speed * delta
	
	# se a posição x do obstáculo for menor que o daspawn_x, execute o código abaixo
	if global_position.x < despawn_x:
		# função é nativa do godot que faz objeto sumir
		queue_free()

# função que vê se o collision do objeto encostou em um outra colisão
func _on_body_entered(body: Node2D) -> void:
	# se a colisão for especificamente um Characterbody2d (nosso player) printar "Colisão"
	if body is CharacterBody2D:
		print("Colisão")
	
