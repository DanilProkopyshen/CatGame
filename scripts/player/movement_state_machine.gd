class_name MovementStateMachine
extends Node

@export var initial_state: MovementState

var current_state: MovementState
var states: Dictionary = {}

# Call this from the owner's _ready() and pass `self` as the entity
func init(entity: Entity) -> void: # function when for the first time creating machine for player/entity
	for child in get_children(): # check all player/entity children
		if child is MovementState: # if player/entity child is a state
			child.entity = entity # add entity as attribute to state to control things inside entity like knockback, sprite flip so on
			# States are looked up by their lowercase node name,
			# e.g. a node named "KnockedBack" is reachable as "knockedback"
			states[child.name.to_lower()] = child # pretty straightforward
			child.state_transition.connect(_on_state_transition) # no idea, signals I think

	if initial_state: # if initial state exists (i assume from export)
		current_state = initial_state # assign it to current
		current_state.enter() # start state with whatever it does

# Call this from the owner's _physics_process()
func update(delta: float) -> void: # every frame while state is active
	if current_state: # if state exists and not null i assume
		current_state.update(delta) # keep updating it each frame

# Force a transition from outside the state machine (e.g. apply_knockback)
func transition_to(state_name: String) -> void: # used to change states and will be run by states themselves I assume
	if not states.has(state_name): # if states dict doesnt have state that we wanna change to
		push_warning("MovementStateMachine: unknown state '%s'" % state_name) # do warning
		return # and end function
	if current_state: # otherwise, if current state exists
		current_state.exit() # leave that state
	current_state = states[state_name] # and make the current state the one we transition to
	current_state.enter() # enter the new state

func _on_state_transition(new_state_name: String) -> void: # triggers transition from signal I think
	transition_to(new_state_name)
