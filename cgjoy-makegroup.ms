fn MakeGroup=
(
	pta=point size:1.5 centermarker:false axistripod:false cross:false box:true wireColor:[255,0,0]
	ptb=point size:1.2 centermarker:false axistripod:false cross:false box:true wireColor:[87,225,87]
	pta.transform=selection[1].transform
	pta.parent=selection[selection.count]
	AlignToParent(pta)
	ptb.transform=pta.transform
	pta.parent=ptb
	for i=1 to (selection.count-1) do
	( 
				selection[i].parent=pta
				)
)    
