fn MirrorCon=
(
	
	for i=1 to (selection.count-1) do
	(
		setobj=selection[i]
		getobj=selection[selection.count]
		pos=getobj.pos
		rot=getobj.rotation
		setobj.rotation=(quat rot.x (rot.y*-1) (rot.z*-1) rot.w) 
		setobj.pos=pos*[-1,1,1]
		)
)

