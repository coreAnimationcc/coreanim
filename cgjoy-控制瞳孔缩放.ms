attributes eyesctrl
redefine:def
(
	parameters eyesP rollout:eyesR
	(
		pupil type:#float UI:(pupilSP,pupilSL)
		)
	rollout eyesR "Í«¿×¿ØÖÆ"
	(
	    spinner pupilSP "Ëõ·Å" range:[-60,40,0] align:#left offset:[0,30] across:2 fieldwidth:50
	    slider pupilSL ""  range:[-60,40,0] orient:#vertical align:#right
	   )
	)
	custAttributes.add $.'Attribute Holder' def
	def=custAttributes.getdef $.'Attribute Holder'.eyesctrl