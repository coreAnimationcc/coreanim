fn AddPoints=
(
	pts=#()
	for x in selection do
	(
		pt=point size:1 centermarker:false axistripod:false cross:false box:true wirecolor:[28,28,177]
		pt.transform=x.transform
		append pts pt
		)
	for i=1 to selection.count do
	(
		a=selection[i]
		PosCon=position_constraint()
		a.pos.controller=poscon
		PosCon.appendTarget pts[i] 100
		
		if i<selection.count then
			(
			lookAtCon=LookAt_constraint()
			a.rotation.controller=lookAtCon
			lookAtCon.appendTarget pts[i+1] 100
			lookAtCon.lookat_vector_length=0
			lookAtCon.upnode_world=false
			lookAtCon.pickupNode=pts[i]
			)
		)
	)