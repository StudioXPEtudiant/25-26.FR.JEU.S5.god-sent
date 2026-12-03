extends RigidBody3D

var MaxSpeed= 5
var MaxSpeedEvil= -5
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	var moveSpeed: float=15
	var left ="left"
	var right = "right"
	var up = "move up"
	var down = "down"
	var verticalAxe=Input.get_axis(up,down)
	var horizontalAxe=Input.get_axis(left,right)
	var orientationChanged: bool=false
	var newVelocity = get_linear_velocity()
	#print_debug(horizontalAxe)
	
	print_debug(verticalAxe,horizontalAxe)
	#print_debug(linear_velocity)
	#print_debug(self.global_position)
	var direction=Vector3(horizontalAxe,0,verticalAxe).normalized()
	linear_velocity+=moveSpeed*direction*delta
	linear_velocity.y
	print_debug(linear_velocity)
	if linear_velocity.x>MaxSpeed:
		linear_velocity.x=MaxSpeed
	if linear_velocity.x<0 and linear_velocity.x<MaxSpeedEvil:
		linear_velocity.x=MaxSpeedEvil
	if linear_velocity.z<0 and linear_velocity.z<MaxSpeedEvil:
		linear_velocity.z=MaxSpeedEvil
	if linear_velocity.z>MaxSpeed:
		linear_velocity.z=MaxSpeed
	if verticalAxe==(1):
		if linear_velocity.z<0:
			linear_velocity.z=linear_velocity.z/1.2
	if verticalAxe==(-1):
		if linear_velocity.z>0:
			linear_velocity.z=linear_velocity.z/1.2
	if horizontalAxe==(1):
		if linear_velocity.x<0:
			linear_velocity.x=linear_velocity.x/1.2
	if horizontalAxe==(-1):
		if linear_velocity.x>0:
			linear_velocity.x=linear_velocity.x/1.2
	linear_velocity.y=-10
	#make sure that to reset the cubes movment so that it doesnt keep going one dirrection when it shouldn't
	if verticalAxe==0 and horizontalAxe==-1 and( linear_velocity.z<-0.0001 or linear_velocity.z>0.0001) :
		
		linear_velocity.z=linear_velocity.z/1.2
	if verticalAxe==0 and horizontalAxe==1 and( linear_velocity.z<-0.0001 or linear_velocity.z>0.0001) :
		
		linear_velocity.z=linear_velocity.z/1.2
	if verticalAxe==1 and horizontalAxe==0 and( linear_velocity.x<-0.0001 or linear_velocity.x>0.0001) :
		
		linear_velocity.x=linear_velocity.x/1.2
	if verticalAxe==-1 and horizontalAxe==0 and( linear_velocity.x<-0.0001 or linear_velocity.x>0.0001) :
		
		linear_velocity.x=linear_velocity.x/1.2
	if verticalAxe==0 and horizontalAxe==0 :
		linear_velocity.x=linear_velocity.x*0.95
		linear_velocity.z=linear_velocity.z*0.95
		
		
	
	
		
	#if orientationChanged  :
		##linear_velocity=newVelocity+externalimpulse
		#pass
	pass
