extends CharacterBody2D

const GRAVITY : int = 3985      # Força que empurra o player pra baixo
const JUMP_SPEED : int =  -1225 # Força que empurra o player pra cima quando aperta espaço

# Função que aplica as forças acima no objeto Player
func _physics_process(delta):
	velocity.y += GRAVITY * delta
	# Verifica se o jogador está no chão
	if is_on_floor() :
		#Se tiver no chão ele pode apertar espaço pra pular (se tiver no ar não pode)
		if Input.is_action_pressed("ui_accept") :
			velocity.y = JUMP_SPEED
	
	
	move_and_slide()
	
