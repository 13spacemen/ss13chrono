

/turf/station/command/floor
	name = "floor"; icon_state = "Floor3"

	icon = 'Icons.dmi'
	updatecell = 1
/turf/station/command/floor/other
	icon_state = "Floor"
/turf/station/command/floor/updatecell()
	oxygen = 756000
	firelevel = 0
	co2 = 0
	poison = 0
	sl_gas = 0
	n2 = 0
/turf/station/command/floor/attack_paw(mob/user)
	return attack_hand(user)
/turf/station/command/floor/attack_hand(mob/user)
	if(!user:canmove || (user:restrained() || !user:pulling)) return
	if(user:pulling:anchored) return
	if(user:pulling:loc != user:loc && get_dist(user, user:pulling) > 1) return



	if(ismob(user:pulling))
		var/M = user:pulling
		var/t = M:pulling
		M:pulling = null
		step(user:pulling, get_dir(user:pulling:loc, src))
		M:pulling = t
	else
		step(user:pulling, get_dir(user:pulling:loc, src))




























/obj/begin
	icon_state = "begin"
	icon = 'stationobjs.dmi'
	anchored = 1
/turf/station/command/wall
	name = "wall"
	icon_state = "CCWall"
	icon = 'wall.dmi'
	opacity = 1
	density = 1
	updatecell = 0
/turf/station/command/wall/other
	icon_state = "r_wall"
/obj/begin/verb/ready()
	set src in usr.loc
	if(!istype(usr, /mob/human) || usr.start)
		usr << "You have already started!"
		return
	var/mob/M = usr
	get_dna_ready(M)
	if(!M:w_uniform && !ticker)
		if(M:gender == "female")
			M:w_uniform = new /obj/item/weapon/clothing/under/pink(M)
		else
			M:w_uniform = new /obj/item/weapon/clothing/under/blue(M)
		M:w_uniform:layer = 20
		M:shoes = new /obj/item/weapon/clothing/shoes/brown(M)
		M:shoes:layer = 20
	else
		M << "You will have to find clothes from the station."
	if(ticker && !M:l_hand)
		var/obj/item/weapon/card/id/I = new /obj/item/weapon/card/id(M)
		var/choose
		var/L = list("Technical Assistant", "Research Assistant", "Staff Assistant", "Medical Assistant")
		if(L:Find(M:occupation1))
			choose = M:occupation1
		else
			choose = pick(L)
		switch(choose)
			if("Research Assistant")
				I:assignment = "Research Assistant"
				I:registered = M:rname
				I:access_level = 0
				I:lab_access = 0
				I:engine_access = 0
				I:air_access = 0
			if("Technical Assistant")
				I:assignment = "Technical Assistant"
				I:registered = M:rname
				I:access_level = 0
				I:lab_access = 0
				I:engine_access = 0
				I:air_access = 0
			if("Medical Assistant")
				I:assignment = "Medical Assistant"
				I:registered = M:rname
				I:access_level = 0
				I:lab_access = 0
				I:engine_access = 0
				I:air_access = 0
			if("Staff Assistant")
				I:assignment = "Staff Assistant"
				I:registered = M:rname
				I:access_level = 0
				I:lab_access = 0
				I:engine_access = 0
				I:air_access = 0
		I:name = "[I:registered]'s ID Card ([I:access_level]>[I:lab_access]-[I:engine_access]-[I:air_access])"
		I:layer = 20
		M:l_hand = I
	M:start = 1
	M:update_face()
	M:update_body()
/obj/begin/proc/get_dna_ready(mob/user)
	var/M = user
	if(!M:primary)
		M:r_hair = M:nr_hair
		M:b_hair = M:nb_hair
		M:g_hair = M:ng_hair
		M:s_tone = M:ns_tone

		var/t1 = rand(1000, 1500)
		dna_ident += t1
		if(dna_ident > 65536)
			dna_ident = rand(1, 1500)
		M:primary = new /obj/dna(null)
		M:primary:uni_identity = "[add_zero(num2hex(dna_ident), 4)]"






		var/t2 = add_zero(num2hex(M:nr_hair), 2)
		M:primary:uni_identity = "[M:primary:uni_identity][t2]"
		t2 = add_zero(num2hex(M:ng_hair), 2)
		M:primary:uni_identity = "[M:primary:uni_identity][t2]"
		t2 = add_zero(num2hex(M:nb_hair), 2)
		M:primary:uni_identity = "[M:primary:uni_identity][t2]"

		t2 = add_zero(num2hex(M:r_eyes), 2)
		M:primary:uni_identity = "[M:primary:uni_identity][t2]"
		t2 = add_zero(num2hex(M:g_eyes), 2)
		M:primary:uni_identity = "[M:primary:uni_identity][t2]"
		t2 = add_zero(num2hex(M:b_eyes), 2)
		M:primary:uni_identity = "[M:primary:uni_identity][t2]"

		t2 = add_zero(num2hex(-M:ns_tone + 35), 2)
		M:primary:uni_identity = "[M:primary:uni_identity][t2]"
		t2 = M:gender == "male" ? "[num2hex(rand(1, 124))]" : "[num2hex(rand(127, 250))]"
		if(length(t2) < 2)
			M:primary:uni_identity = "[M:primary:uni_identity]0[t2]"
		else
			M:primary:uni_identity = "[M:primary:uni_identity][t2]"
		M:primary:spec_identity = "5BDFE293BA5500F9FFFD500AAFFE"
		M:primary:struc_enzyme = "CDE375C9A6C25A7DBDA50EC05AC6CEB63"















		var/cough
		var/epil
		var/b_vis
		var/Tourette
		var/stutter
		if(rand(1, 3125) == 13)
			M:need_gl = 1
			M:be_epil = 1
			M:be_cough = 1
			M:be_tur = 1
			M:be_stut = 1
		if(M:need_gl)
			b_vis = add_zero("[num2hex(rand(10, 1400))]", 3)
			M:disabilities = M:disabilities | 1
			M << "\blue You need glasses!"
		else
			b_vis = "5A7"
		if(M:be_epil)
			epil = add_zero("[num2hex(rand(10, 1400))]", 3)
			M:disabilities = M:disabilities | 2
			M << "\blue You are epileptic!"
		else
			epil = "6CE"
		if(M:be_cough)
			cough = add_zero("[num2hex(rand(10, 1400))]", 3)
			M:disabilities = M:disabilities | 4
			M << "\blue You have a chronic coughing syndrome!"
		else
			cough = "EC0"
		if(M:be_tur)
			epil = add_zero("[num2hex(rand(10, 1400))]", 3)
			M:disabilities = M:disabilities | 8
			M << "\blue You have Tourette syndrome!"
		else
			Tourette = "5AC"
		if(M:be_stut)
			stutter = add_zero("[num2hex(rand(10, 1400))]", 3)
			M:disabilities = M:disabilities | 16
			M << "\blue You have a stuttering problem!"
		else
			stutter = "A50"
		M:primary:struc_enzyme = "CDE375C9A6C2[b_vis]DBD[stutter][cough][Tourette][epil]B63"
		M:primary:use_enzyme = "493DB249EB6D13236100A37000800AB71"
		M:primary:n_chromo = 28
/obj/begin/verb/enter()
	set src in usr.loc
	if(!enter_allowed)
		usr << "\blue There is an administrative lock on entering the game!"
		return
	if(!usr.start || !istype(usr, /mob/human))
		usr << "\blue<B>You aren't ready! Use the ready verb on this pad to set up your character!</B>"
		return
	if(ctf)
		var/rogue = locate("landmark*CTF-rogue")
		usr.loc = rogue:loc
		usr << "<B>It's CTF mode. You are a late joiner so you are a Rogue!</B>"
		usr << "\blue Now teleporting."
		if(ticker)
			var/H = usr
			if(istype(H, /mob/human))
				reg_dna["[H:primary:uni_identity]"] = H:rname
		return
	var/M = usr
	var/start_loc = list()
	if(M:key in list("Thief jack", "Link43130", "Hutchy2k1", "Easty", "Exadv1"))
		start_loc["Supply Station"] = locate(77, 40, 10)

	lbl1
	var/A = locate(/area/sleep_area)
	var/L = list()
	for(var/T as turf in A)
		L += T
	start_loc["SS13"] = pick(L)


	if(locate("spstart[M:ckey]"))
		for(var/obj/sp_start/S in world)
			if(S:tag == "spstart[M:ckey]")
				start_loc["[S:desc]"] = S
	var/obj/option = input(M, "Where should you start?", "Start Selector") in start_loc
	if(!usr.start || (!istype(usr, /mob/human) || usr.loc != loc)) return
	if(ticker)
		reg_dna["[M:primary:uni_identity]"] = M:rname
	var/S = start_loc[option]
	if(istype(S, /obj/sp_start))
		M << "\blue Now teleporting to special location."
		if(S:special == 2)
			for(var/obj/O in M)
				del(O)
			M:loc = S:loc
		else if(S:special == 3)
			for(var/obj/O in M)
				del(O)
			var/O = new /mob/monkey(S:loc)
			M:client:mob = O
			O:loc = S:loc
			del(M)
		else
			M:loc = S:loc
	else if(isturf(S))
		M << "\blue Now teleporting."
		M:loc = S

















/obj/machinery/computer/hologram_comp
	icon_state = "holo_console0"
	name = "Hologram Computer"
	var/projector
	var/temp
	var/lumens = 0
	var/h_r = 245
	var/h_g = 245
	var/h_b = 245
	icon = 'stationobjs.dmi'
/obj/machinery/computer/hologram_comp/New()
	..()
	spawn(10)
		projector = locate(/obj/machinery/hologram_proj) in get_step(loc, NORTH)
/obj/machinery/computer/hologram_comp/DblClick()
	if(get_dist(src, usr) > 1)
		return 0
	show_console(usr)
/obj/machinery/computer/hologram_comp/proc/render()
	var/icon/I = icon('human.dmi', "male")
	if(lumens >= 0)
		I:Blend(rgb(lumens, lumens, lumens), 0)
	else
		I:Blend(rgb(-lumens, -lumens, -lumens), 1)
	I:Blend(icon('human.dmi', "mouth"), 3)

	var/icon/U = icon('human.dmi', "diaper")

	I:Blend(U, 3)
	U = icon('mob.dmi', "hair_a")
	U:Blend(rgb(h_r, h_g, h_b), 0)
	I:Blend(U, 3)
	projector:projection:icon = I
/obj/machinery/computer/hologram_comp/proc/show_console(mob/user)
	user:machine = src
	var/dat
	if(temp)
		dat = "[temp]<BR><BR><A href='?src=\ref[src];temp=1'>Clear</A>"
	else
		lbl1









		dat = "<B>Hologram Status:</B><HR>\nPower: <A href='?src=\ref[src];power=1'>[projector:projection ? "On" : "Off"]</A><HR>\n<B>Hologram Control:</B><BR>\nColor Luminosity: [-lumens + 35]/220 <A href='?src=\ref[src];reset=1'>\[Reset\]</A><BR>\nLighten: <A href='?src=\ref[src];light=1'>1</A> <A href='?src=\ref[src];light=10'>10</A><BR>\nDarken: <A href='?src=\ref[src];light=-1'>1</A> <A href='?src=\ref[src];light=-10'>10</A><BR>\n<BR>\nHair Color: ([h_r],[h_g],[h_b]) <A href='?src=\ref[src];h_reset=1'>\[Reset\]</A><BR>\nRed (0-255): <A href='?src=\ref[src];h_r=-300'>\[0\]</A> <A href='?src=\ref[src];h_r=-10'>-10</A> <A href='?src=\ref[src];h_r=-1'>-1</A> [h_r] <A href='?src=\ref[src];h_r=1'>1</A> <A href='?src=\ref[src];h_r=10'>10</A> <A href='?src=\ref[src];h_r=300'>\[255\]</A><BR>\nGreen (0-255): <A href='?src=\ref[src];h_g=-300'>\[0\]</A> <A href='?src=\ref[src];h_g=-10'>-10</A> <A href='?src=\ref[src];h_g=-1'>-1</A> [h_g] <A href='?src=\ref[src];h_g=1'>1</A> <A href='?src=\ref[src];h_g=10'>10</A> <A href='?src=\ref[src];h_g=300'>\[255\]</A><BR>\nBlue (0-255): <A href='?src=\ref[src];h_b=-300'>\[0\]</A> <A href='?src=\ref[src];h_b=-10'>-10</A> <A href='?src=\ref[src];h_b=-1'>-1</A> [h_b] <A href='?src=\ref[src];h_b=1'>1</A> <A href='?src=\ref[src];h_b=10'>10</A> <A href='?src=\ref[src];h_b=300'>\[255\]</A><BR>"

	user << browse(dat, "window=hologram_console")
/obj/machinery/computer/hologram_comp/Topic(href, href_list)
	if(get_dist(src, usr) <= 1)
		flick("holo_console1", src)
		if(href_list["power"])
			if(projector:projection)
				projector:icon_state = "hologram0"
				del(projector:projection)
			else
				projector:projection = new /obj/projection(projector:loc)
				projector:projection:icon = 'human.dmi'
				projector:projection:icon_state = "male"
				projector:icon_state = "hologram1"
				render()
		else





			if(href_list["h_r"])
				if(projector:projection)
					h_r += text2num(href_list["h_r"])
					h_r = min(max(h_r, 0), 255)
					render()
			else if(href_list["h_g"])
				if(projector:projection)
					h_g += text2num(href_list["h_g"])
					h_g = min(max(h_g, 0), 255)
					render()
			else if(href_list["h_b"])
				if(projector:projection)
					h_b += text2num(href_list["h_b"])
					h_b = min(max(h_b, 0), 255)
					render()
			else
				if(href_list["light"])
					if(projector:projection)
						lumens += text2num(href_list["light"])
						lumens = min(max(lumens, -185), 35)
						render()
				else
					if(href_list["reset"])
						if(projector:projection)
							lumens = 0
							render()
					else
						if(href_list["temp"])
							temp = null
		for(var/mob/M in viewers(1, src))
			if(M:client && M:machine == src) show_console(M)

/obj/projection
	name = "Projection"
	anchored = 1
