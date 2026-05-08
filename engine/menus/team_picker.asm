; PML Team Picker

def PML_PICKER_COUNT equ 71

PMLTeamPicker::
	xor a
	ld [wPMLPickerIndex], a
	ld [wPMLPickerDone], a
	ld [wPartyCount], a
	ld hl, wPartySpecies
	ld b, 7
.initParty
	ld a, $ff
	ld [hli], a
	dec b
	jr nz, .initParty
	call GBPalWhiteOut
	call ClearScreen
	ld b, SET_PAL_POKEDEX
	call RunPaletteCommand
	call GBPalNormal

.mainLoop
	call PMLDrawScreen
	call PMLHandleInput
	; Check if team is full and START pressed
	ld a, [wPMLPickerDone]
	and a
	ret nz
	jr .mainLoop

PMLDrawScreen:
	call ClearScreen
	; Title
	hlcoord 1, 0
	ld de, .title
	call PlaceString
	; Get species
	ld a, [wPMLPickerIndex]
	ld c, a
	ld b, 0
	ld hl, PMLFinalEvoList
	add hl, bc
	ld a, [hl]
	ld [wCurPartySpecies], a
	ld [wCurSpecies], a
	ld [wPokedexNum], a
	; Pokemon name
	ld [wNamedObjectIndex], a
	call GetMonName
	hlcoord 1, 3
	ld de, wNameBuffer
	call PlaceString
	; Team count
	hlcoord 1, 5
	ld de, .teamText
	call PlaceString
	ld a, [wPartyCount]
	add "0"
	hlcoord 7, 5
	ld [hl], a
	; ADD or REMOVE
	call PMLIsInTeam
	jr nz, .showRemove
	hlcoord 1, 7
	ld de, .addText
	call PlaceString
	jr .showNav
.showRemove
	hlcoord 1, 7
	ld de, .removeText
	call PlaceString
.showNav
	hlcoord 1, 9
	ld de, .navText
	call PlaceString
	; START hint
	ld a, [wPartyCount]
	cp 6
	jr nz, .noStart
	hlcoord 1, 11
	ld de, .startText
	call PlaceString
.noStart
	ret
.title		db "PICK YOUR TEAM@"
.teamText	db "TEAM: @"
.addText	db "A: ADD@"
.removeText	db "A: REMOVE@"
.navText	db "<LEFT/RIGHT>: BROWSE@"
.startText	db "START: BEGIN!@"

PMLHandleInput:
	xor a
	ld [wPMLPickerDone], a
.wait
	call Joypad
	ld a, [hJoyPressed]
	and a
	jr z, .wait
	; RIGHT
	bit B_PAD_RIGHT, a
	jr z, .notRight
	ld a, [wPMLPickerIndex]
	inc a
	cp PML_PICKER_COUNT
	jr c, .setIdx
	xor a
	jr .setIdx
.notRight
	bit B_PAD_LEFT, a
	jr z, .notLeft
	ld a, [wPMLPickerIndex]
	dec a
	jr nc, .setIdx
	ld a, PML_PICKER_COUNT - 1
.setIdx
	ld [wPMLPickerIndex], a
	ret
.notLeft
	bit B_PAD_A, a
	jr z, .notA
	call PMLToggle
	ret
.notA
	bit B_PAD_START, a
	jr z, .notStart
	ld a, [wPartyCount]
	cp 6
	ret nz
	ld a, 1
	ld [wPMLPickerDone], a
	ret
.notStart
	ret

PMLToggle:
	ld a, [wPMLPickerIndex]
	ld c, a
	ld b, 0
	ld hl, PMLFinalEvoList
	add hl, bc
	ld a, [hl]
	ld d, a
	call PMLIsInTeam
	jr nz, .remove
	; Add
	ld a, [wPartyCount]
	cp 6
	ret z
	ld a, d
	ld [wCurPartySpecies], a
	ld a, 100
	ld [wCurEnemyLevel], a
	xor a
	ld [wMonDataLocation], a
	call AddPartyMon
	call PMLSetPickedMonMoves
	ret
.remove
	ld hl, wPartySpecies
	ld b, 0
.scan
	ld a, [hli]
	cp $ff
	ret z
	cp d
	jr z, .found
	inc b
	jr .scan
.found
	ld a, b
	ld [wWhichPokemon], a
	call RemovePokemon
	ret

PMLIsInTeam:
	ld a, [wPMLPickerIndex]
	ld c, a
	ld b, 0
	ld hl, PMLFinalEvoList
	add hl, bc
	ld a, [hl]
	ld d, a
	ld hl, wPartySpecies
.scan
	ld a, [hli]
	cp $ff
	xor a	; clear Z if we hit end
	ret z
	cp d
	ret z
	jr .scan

PMLFinalEvoList:
	db VENUSAUR, CHARIZARD, BLASTOISE, BUTTERFREE, BEEDRILL
	db PIDGEOT, RATICATE, FEAROW, ARBOK, RAICHU
	db SANDSLASH, NIDOQUEEN, NIDOKING, CLEFABLE, NINETALES
	db WIGGLYTUFF, GOLBAT, VILEPLUME, PARASECT, VENOMOTH
	db DUGTRIO, PERSIAN, GOLDUCK, PRIMEAPE, ARCANINE
	db POLIWRATH, ALAKAZAM, MACHAMP, VICTREEBEL, TENTACRUEL
	db GOLEM, RAPIDASH, SLOWBRO, MAGNETON, FARFETCHD
	db DODRIO, DEWGONG, MUK, CLOYSTER, GENGAR
	db HYPNO, KINGLER, ELECTRODE, EXEGGUTOR, MAROWAK
	db HITMONLEE, HITMONCHAN, LICKITUNG, WEEZING, RHYDON
	db CHANSEY, KANGASKHAN, STARMIE, MR_MIME, SCYTHER
	db JYNX, ELECTABUZZ, MAGMAR, PINSIR, TAUROS
	db GYARADOS, LAPRAS, DITTO, VAPOREON, JOLTEON
	db FLAREON, PORYGON, OMASTAR, KABUTOPS, AERODACTYL
	db SNORLAX
