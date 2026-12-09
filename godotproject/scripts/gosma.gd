extends Node2D
var main_gosma: LimboHSM
const veloc = 10
var direcao = -1


@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var ray_cast_2d_3: RayCast2D = $RayCast2D2
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sono: RayCast2D = $sono
@onready var sono_2: RayCast2D = $sono2

func _ready() -> void:
	initiate_state_machine()


func _process(delta):
	
	pass
	
func initiate_state_machine(): 
	main_gosma = LimboHSM.new()
	add_child(main_gosma)
	
	var dormindo_state = LimboState.new().named("dormindo").call_on_enter(dormindo_start).call_on_update(dormindo_update)
	var Perseguindo_state = LimboState.new().named("Perseguindo").call_on_enter(Perseguindo_start).call_on_update(Perseguindo_update)
	var Procurando_state = LimboState.new().named("Procurando").call_on_enter(Procurando_start).call_on_update(Procurando_update)
	var dano_state = LimboState.new().named("dano").call_on_enter(dano_start).call_on_update(dano_update)
	
	main_gosma.add_child(dormindo_state)
	main_gosma.add_child(Perseguindo_state)
	main_gosma.add_child(Procurando_state)
	main_gosma.add_child(dano_state)
	
	main_gosma.initial_state = dormindo_state
	
	main_gosma.add_transition(dormindo_state, Perseguindo_state, &"acordar")
	main_gosma.add_transition(Perseguindo_state, Procurando_state, &"procurar")
	main_gosma.add_transition(Perseguindo_state, dormindo_state, &"dormindo")
	main_gosma.add_transition(main_gosma.ANYSTATE, dano_state, &"dano")
	
	main_gosma.initialize(self)
	main_gosma.set_active(true)
	

	
	
func dormindo_start():
	print("dormindo_start")
	animated_sprite.play("dormindo")

func dormindo_update(delta):
	if sono.is_colliding():
		main_gosma.dispatch(&"acordar")
func Perseguindo_start():
	print("Perseguindo_start")
	animated_sprite.play("Perseguindo")
	
func Perseguindo_update(delta):
	if sono.is_colliding(): 
		position.x += direcao * veloc * delta
	else:
		main_gosma.dispatch(&"procurar")
		
		
func Procurando_start():
	print("Procurando_start")
	animated_sprite.play("Perdeu")
	
func Procurando_update(delta: float):
	position.x += -1 * direcao * veloc * delta
	animated_sprite.play("Procurando")
	if sono_2.is_colliding():
		main_gosma.dispatch(&"dormindo")
	
func dano_start():
	pass
func dano_update():
	pass

	
