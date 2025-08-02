extends Node2D
@onready var progress_bar: ProgressBar = $ProgressBar
@export var increase:int=20
@export var decayValue:float=0.2
@export var incrementDecayValue:float=0.2
@export var steps:int=0
@export var incrementMaxSteps:int=10
@export var maxSteps:int=20
@onready var timer: Timer = $Timer
@onready var rock: Sprite2D = $rock



var init:bool=true
func _ready():
	print("Hello world")

func _process(delta: float) -> void:
	#Complete Run
	completeRun()
	#Reboot
	rebootBar()
	#Decay
	progress_bar.value-= decayValue
	#Action
	if(Input.is_action_just_pressed("pull")):
		init=false
		progress_bar.value+=20
		if(rock.position.x>=1100):
			rock.position.x=525.0
			rock.position.y=568.0
	#Death
	death()


func completeRun():
	if(steps==maxSteps):
		decayValue+=incrementDecayValue
		maxSteps+=incrementMaxSteps
		
func rebootBar():
	if(progress_bar.value==progress_bar.max_value):
		progress_bar.value=0
		steps+=1
		print("La cantidad de pasos es ", steps)
		rock.position.x+=20
		rock.position.y-=20
		rock.rotate(30)
		await get_tree().create_timer(0.1).timeout
		rock.rotate(30)
		timer.start()
		   
func death():				 	  
	if(progress_bar.value==0 and init==false and timer.time_left==0):
		print("You are dead")
