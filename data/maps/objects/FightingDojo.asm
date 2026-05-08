object_const_def
	const_export FIGHTINGDOJO_KARATE_MASTER
	const_export FIGHTINGDOJO_BLACKBELT1
	const_export FIGHTINGDOJO_BLACKBELT2
	const_export FIGHTINGDOJO_BLACKBELT3
	const_export FIGHTINGDOJO_BLACKBELT4
	const_export FIGHTINGDOJO_HITMONLEE_POKE_BALL
	const_export FIGHTINGDOJO_HITMONCHAN_POKE_BALL

FightingDojo_Object:
	db $3 ; border block

	def_warp_events
	warp_event  4, 11, CINNABAR_GYM, 1
	warp_event  5, 11, CINNABAR_GYM, 1

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_GIRL, STAY, DOWN, TEXT_SAFFRONGYM_SABRINA, OPP_SABRINA, 1

	def_warps_to FIGHTING_DOJO
