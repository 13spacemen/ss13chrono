



/obj/move/airtunnel
	icon_state = "floor"
	var/deployed = 0; var/obj/move/airtunnel/next = null; var/obj/move/airtunnel/previous = null
/datum/air_tunnel
	var/connectors = list()
	var/operating = 0
/datum/air_tunnel/air_tunnel1/New()
	..()
	for(var/obj/move/airtunnel/A in locate(/area/airtunnel1))
		A:master = src
		A:create()
		connectors += A
/datum/air_tunnel
	var/siphon_status = 0
	var/air_stat = 0
/datum/air_tunnel/proc/siphons()
	switch(siphon_status)
		if(0)
			for(var/obj/machinery/atmoalter/siphs/S in locate(/area/airtunnel1))
				S:t_status = 3
		if(1)
			for(var/obj/machinery/atmoalter/siphs/fullairsiphon/S in locate(/area/airtunnel1))
				S:t_status = 2
				S:t_per = 1000000
			for(var/obj/machinery/atmoalter/siphs/scrubbers/S in locate(/area/airtunnel1))
				S:t_status = 3
		if(2)
			for(var/obj/machinery/atmoalter/siphs/S in locate(/area/airtunnel1))
				S:t_status = 4
		if(3)
			for(var/obj/machinery/atmoalter/siphs/fullairsiphon/S in locate(/area/airtunnel1))
				S:t_status = 1
				S:t_per = 1000000
			for(var/obj/machinery/atmoalter/siphs/scrubbers/S in locate(/area/airtunnel1))
				S:t_status = 3
/datum/air_tunnel/proc/stop()
	operating = 0
/datum/air_tunnel/proc/extend()
	if(operating) return
	operating = 2
	while(operating == 2)
		var/ok = 1
		for(var/obj/move/airtunnel/connector/A in src.connectors)
			if(!A:current:next)
				operating = 0
				return
			if(!A:move_left()) ok = 0
		if(!ok)
			operating = 0
		else
			for(var/obj/move/airtunnel/connector/A in connectors)
				if(A:current)
					A:current:next:loc = get_step(A:current:loc, EAST)
					A:current = A:current:next
					A:current:deployed = 1
				else operating = 0
		sleep(20)
/datum/air_tunnel/proc/retract()
	if(operating) return
	operating = 1
	while(operating == 1)
		var/ok = 1
		for(var/obj/move/airtunnel/connector/A in src.connectors)
			if(A:current == A)
				operating = 0
				return
			if(A:current)
				A:current:loc = null
				A:current:deployed = 0
				A:current = A:current:previous
			else ok = 0
		if(!ok)
			operating = 0
		else
			for(var/obj/move/airtunnel/connector/A in connectors)
				if(!A:current:move_right()) operating = 0
		sleep(20)






/obj/move/airtunnel/process()
	if(!deployed) return null
	else ..()
/obj/move/airtunnel/connector
	icon_state = "floor-c"
	var/obj/move/airtunnel/current = null
	deployed = 1
/obj/move/airtunnel/connector/create()
	current = src
	next = new /obj/move/airtunnel(null)
	next:master = master
	next:previous = src
	spawn(0) next:create(36, y)
/obj/move/airtunnel/wall
	icon_state = "wall"
/obj/move/airtunnel/connector/wall/create()
	current = src
	next = new /obj/move/airtunnel/wall(null)
	next:master = master
	next:previous = src
	spawn(0) next:create(36, y)
/obj/move/airtunnel/connector/wall
	icon_state = "wall-c"
	opacity = 1
/obj/move/airtunnel/connector/wall/process()
/obj/move/airtunnel/connector/wall/density = 1
/obj/move/airtunnel/connector/wall/updatecell = 0
/obj/move/airtunnel/wall/create(num, y_coord)
	if((num < 7 || num > 14 && num < 21) && y_coord == 72)
		next = new /obj/move/airtunnel(null)
	else
		next = new /obj/move/airtunnel/wall(null)
	next:master = master
	next:previous = src
	if(num > 1)
		spawn(0) next:create(num - 1, y_coord)
/obj/move/airtunnel/wall/move_right()
	flick("wall-m", src)
	return ..()
/obj/move/airtunnel/wall/move_left()
	flick("wall-m", src)
	return ..()
/obj/move/airtunnel/wall
	opacity = 1
	density = 1
/obj/move/airtunnel/wall/process()
/obj/move/airtunnel/wall/updatecell = 0


/obj/move/airtunnel/proc/move_left()
	relocate(get_step(src, WEST))
	if(next && next:deployed)
		return next:move_left()
	else return next
/obj/move/airtunnel/proc/move_right()
	relocate(get_step(src, EAST))
	if(previous && previous:deployed)
		previous:move_right()
	return previous
/obj/move/airtunnel/proc/create(num, y_coord)
	if(y_coord == 72)
		if(num < 7 || num > 14 && num < 21)
			next = new /obj/move/airtunnel(null)
		else
			next = new /obj/move/airtunnel/wall(null)
	else
		next = new /obj/move/airtunnel(null)

	next:master = master
	next:previous = src
	if(num > 1)
		spawn(0) next:create(num - 1, y_coord)














































































/obj/move/airtunnel


	var/r_master
	icon = 'airtunnel.dmi'
/obj/machinery/at_indicator
	icon = 'airtunnel.dmi'
	anchored = 1
/obj/machinery/at_indicator/ex_act(severity)
	switch(severity)
		if(1)
			del(src)
		if(2)
			if(prob(50))
				for(var/x in verbs)
					verbs -= x
				icon_state = "reader_broken"
		if(3)
			if(prob(25))
				for(var/x in verbs)
					verbs -= x
				icon_state = "reader_broken"


/obj/machinery/at_indicator
	icon_state = "reader00"
	name = "Air Tunnel Indicator"
/obj/machinery/at_indicator/proc/update_icon()
	var/status = 0
	if(SS13_airtunnel:operating == 1)
		status = "r"
	else if(SS13_airtunnel:operating == 2)
		status = "e"
	else
		var/obj/move/airtunnel/connector/C = pick(SS13_airtunnel:connectors)
		if(C:current == C)
			status = 0
		else if(!C:current:next)
			status = 2
		else
			status = 1
	icon_state = "reader[SS13_airtunnel:siphon_status == 2 ? "1" : "0"][status]"
/obj/machinery/at_indicator/process()
	update_icon()


/obj/machinery/computer/airtunnel/ex_act(severity)
	switch(severity)
		if(1)
			del(src)
		if(2)
			if(prob(50))
				for(var/x in verbs)
					verbs -= x
				icon_state = "broken"
		if(3)
			if(prob(25))
				for(var/x in verbs)
					verbs -= x
				icon_state = "broken"
/obj/machinery/computer/airtunnel
	icon_state = "console00"
	name = "Air Tunnel Control"
	icon = 'airtunnelcomputer.dmi'
/obj/machinery/computer/airtunnel/attack_paw(mob/user)
	return attack_hand(user)
/obj/machinery/computer/airtunnel/attack_hand(mob/user)
	var/dat = "<HTML><BODY><TT><B>Air Tunnel Controls</B><BR>"
	user:machine = src


	if(SS13_airtunnel:operating == 1)

		dat += "<B>Status:</B> RETRACTING<BR>"
	else if(SS13_airtunnel:operating == 2)

		dat += "<B>Status:</B> EXPANDING<BR>"
	else
		var/obj/move/airtunnel/connector/C = pick(SS13_airtunnel:connectors)
		if(C:current == C)
			dat += "<B>Status:</B> Fully Retracted<BR>"
		else
			if(!C:current:next)
				dat += "<B>Status:</B> Fully Extended<BR>"
			else

				dat += "<B>Status:</B> Stopped Midway<BR>"

	dat += "<A href='?src=\ref[src];retract=1'>Retract</A> <A href='?src=\ref[src];stop=1'>Stop</A> <A href='?src=\ref[src];extend=1'>Extend</A><BR>"
	dat += "<BR><B>Air Level:</B> [SS13_airtunnel:air_stat ? "Acceptable" : "DANGEROUS"]<BR>"
	dat += "<B>Air System Status:</B> "
	switch(SS13_airtunnel:siphon_status)
		if(0)
			dat += "Stopped "
		if(1)
			dat += "Siphoning (Siphons only) "
		if(2)
			dat += "Regulating (BOTH) "
		if(3)
			dat += "RELEASING MAX (Siphons only) "
	dat += "<A href='?src=\ref[src];refresh=1'>(Refresh)</A><BR>"
	dat += "<A href='?src=\ref[src];release=1'>RELEASE (Siphons only)</A> <A href='?src=\ref[src];siphon=1'>Siphon (Siphons only)</A> <A href='?src=\ref[src];stop_siph=1'>Stop</A> <A href='?src=\ref[src];auto=1'>Regulate</A><BR>"
	dat += "<BR><BR><A href='?src=\ref[user];mach_close=computer'>Close</A></TT></BODY></HTML>"
	user << browse(dat, "window=computer;size=400x500")
/obj/machinery/computer/airtunnel/proc/update_icon()
	var/status = 0
	if(SS13_airtunnel:operating == 1)
		status = "r"
	else if(SS13_airtunnel:operating == 2)
		status = "e"
	else
		var/obj/move/airtunnel/connector/C = pick(SS13_airtunnel:connectors)
		if(C:current == C)
			status = 0
		else if(!C:current:next)
			status = 2
		else
			status = 1
	icon_state = "console[SS13_airtunnel:siphon_status >= 2 ? "1" : "0"][status]"
/obj/machinery/computer/airtunnel/process()
	update_icon()
	for(var/mob/M in viewers(1, src))
		if(M:client && M:machine == src) attack_hand(M)
/obj/machinery/computer/airtunnel/Topic(href, href_list)
	if(!istype(usr, /mob/human) && (!ticker || ticker && ticker:mode != "monkey"))
		usr << "\red You don't have the dexterity to do this!"
		return
	if(usr.stat || usr.restrained()) return
	if(usr.contents:Find(src) || get_dist(src, usr) <= 1 && istype(loc, /turf))
		usr.machine = src
		if(href_list["retract"])
			SS13_airtunnel:retract()
		else if(href_list["stop"])
			SS13_airtunnel:operating = 0
		else if(href_list["extend"])
			SS13_airtunnel:extend()
		else if(href_list["release"])
			SS13_airtunnel:siphon_status = 3
			SS13_airtunnel:siphons()
		else if(href_list["siphon"])
			SS13_airtunnel:siphon_status = 1
			SS13_airtunnel:siphons()
		else if(href_list["stop_siph"])
			SS13_airtunnel:siphon_status = 0
			SS13_airtunnel:siphons()
		else if(href_list["auto"])
			SS13_airtunnel:siphon_status = 2
			SS13_airtunnel:siphons()
		else if(href_list["refresh"])
			SS13_airtunnel:siphons()
		add_fingerprint(usr)
		for(var/mob/M in viewers(1, src))
			if(M:client && M:machine == src) attack_hand(M)

/obj/machinery/camera
	var/network = "SS13"
	name = "Security Camera"
	icon_state = "camera"
	var/c_tag
	icon = 'stationobjs.dmi'
	anchored = 1
	var/status = 1




/obj/machinery/camera/attackby(obj/W, mob/user)
	if(istype(W, /obj/item/weapon/wirecutters))
		status = !status
		if(!status)
			for(var/mob/O in viewers(user))
				O:show_message("\red[user] has deactivated [src]!", 1)
			icon_state = "camera1"
		else
			for(var/mob/O in viewers(user))
				O:show_message("\red[user] has reactivated [src]!", 1)
			icon_state = "camera"
/obj/machinery/sec_lock
	name = "Security Pad"
	icon_state = "sec_lock"
	var/obj/item/weapon/card/id/scan
	var/a_type = 0
	icon = 'stationobjs.dmi'
	anchored = 1
/obj/machinery/sec_lock/attack_paw(mob/user)
	return attack_hand(user)
/obj/machinery/sec_lock/attack_hand(mob/user)
	if(loc == user:loc)
		var/dat = {"<B>Security Pad:</B><BR>
Keycard: [scan ? "<A href='?src=\ref[src];card=1'>[scan:name]</A>" : "<A href='?src=\ref[src];card=1'>-----</A>"]<BR>
<A href='?src=\ref[src];door1=1'>Toggle Outer Door</A><BR>
<A href='?src=\ref[src];door2=1'>Toggle Inner Door</A><BR>
<BR>
<A href='?src=\ref[src];em_cl=1'>Emergency Close</A><BR>
<A href='?src=\ref[src];em_op=1'>Emergency Open</A><BR>"}
		user << browse(dat, "window=sec_lock")
/obj/machinery/sec_lock/attackby(nothing, mob/user)
	return attack_hand(user)
/obj/machinery/sec_lock
	var/obj/machinery/door/d1; var/obj/machinery/door/d2
/obj/machinery/sec_lock/New()
	..()
	spawn(2)
		if(a_type == 1)
			d2 = locate(/obj/machinery/door) in locate(x - 2, y - 1, z)
			d1 = locate(/obj/machinery/door) in get_step(src, SOUTHWEST)
		else if(a_type == 2)
			d2 = locate(/obj/machinery/door) in locate(x - 2, y + 1, z)
			d1 = locate(/obj/machinery/door) in get_step(src, NORTHWEST)
		else
			d1 = locate(/obj/machinery/door) in get_step(src, SOUTH)
			d2 = locate(/obj/machinery/door) in get_step(src, SOUTHEAST)
/obj/machinery/sec_lock/Topic(href, href_list)
	if(!istype(usr, /mob/human) && (!ticker || ticker && ticker:mode != "monkey"))
		usr << "\red You don't have the dexterity to do this!"
		return
	if(usr.stat || usr.restrained()) return
	if(!d1 || !d2)
		usr << "\red Error: Cannot interface with door security!"
		return
	if(usr.contents:Find(src) || get_dist(src, usr) <= 1 && istype(loc, /turf))
		usr.machine = src
		if(href_list["card"])
			if(scan)
				scan:loc = loc
				scan = null
			else
				var/I = usr.equipped()
				if(istype(I, /obj/item/weapon/card/id))
					usr.drop_item()
					I:loc = src
					scan = I
		if(href_list["door1"])
			if(scan)
				var/L = list("Prison Security", "Prison Warden", "Security Officer", "Head of Personnel", "Captain")
				if(L:Find(scan:assignment) || scan:lab_access > 4 && scan:access_level > 4)
					if(d1:density) spawn(0) d1:open()
					else spawn(0) d1:close()
		if(href_list["door2"])
			if(scan)
				var/L = list("Prison Security", "Prison Warden", "Security Officer", "Head of Personnel", "Captain")
				if(L:Find(scan:assignment) || scan:lab_access > 4 && scan:access_level > 4)
					if(d2:density) spawn(0) d2:open()
					else spawn(0) d2:close()
		if(href_list["em_cl"])
			if(scan)
				var/L = list("Prison Security", "Prison Warden", "Security Officer", "Head of Personnel", "Captain")
				if(L:Find(scan:assignment) || scan:lab_access > 4 && scan:access_level > 4)
					spawn(0)
						if(!d1:density) d1:close()
					sleep(1)
					spawn(0)
						if(!d2:density) d2:close()
		if(href_list["em_op"])
			if(scan)
				var/L = list("Prison Security", "Prison Warden", "Security Officer", "Head of Personnel", "Captain")
				if(L:Find(scan:assignment) || scan:lab_access > 4 && scan:access_level > 4)
					spawn(0)
						if(d1:density) d1:open()
					sleep(1)
					spawn(0)
						if(d2:density) d2:open()
		add_fingerprint(usr)
		for(var/mob/M in src.loc)
			if(M:client && M:machine == src)
				spawn(0) attack_hand(M)
/obj/machinery/autolathe
	name = "Autolathe"
	icon_state = "autolathe"
	var/m_amount = 0
	var/g_amount = 0
	var/operating = 0
	var/opened = 0
	var/temp
	icon = 'stationobjs.dmi'
/obj/machinery/autolathe/attackby(obj/O, mob/user)
	if(istype(O, /obj/item/weapon/sheet/metal))
		if(m_amount < 150000)
			m_amount += O:height * O:width * O:length * 1000000
			O:amount--
			if(O:amount < 1) del(O)
	else if(istype(O, /obj/item/weapon/sheet/glass))
		if(g_amount < 75000)
			g_amount += O:height * O:width * O:length * 1000000
			O:amount--
			if(O:amount < 1) del(O)
	else if(istype(O, /obj/item/weapon/screwdriver))
		if(!operating)
			opened = !opened
			icon_state = "autolathe[opened ? "f" : null]"
		else
			user << "\red The machine is in use. You can not maintain it now."
	else
		spawn(0) attack_hand(user)
/obj/machinery/autolathe/attack_paw(mob/user)
	return attack_hand(user)
/obj/machinery/autolathe/attack_hand(mob/user)
	var/dat
	if(temp)
		dat = "<TT>[temp]</TT><BR><BR><A href='?src=\ref[src];temp=1'>Clear Screen</A>"
	else
		dat = {"<B>Metal Amount:</B> [m_amount] cubic centimeters (MAX: 150,000)<BR>
<FONT color = blue><B>Glass Amount:</B></FONT> [g_amount] cubic centimeters (MAX: 75,000)<HR>"}
		var/L = list()
		L["screwdriver"] = "Make Screwdriver {40 cc}"
		L["wirecutters"] = "Make Wirecutters {80 cc}"
		L["wrench"] = "Make Wrench {150 cc}"
		L["crowbar"] = "Make Crowbar {150 cc}"
		L["screw"] = "Make Screw (1) {3 cc}"
		L["5screws"] = "Make Screws (5) {14 cc}"
		L["rod_t"] = "Make Rod (1x20) {20 cc}"
		L["rod_l"] = "Make Rod (5x250) {1250 cc}"
		L["grille_1"] = "Make Grille (250x250x1) {27345 cc}"
		L["sheet_1"] = "Make Sheet (20x10x.01) {2 cc}"
		L["sheet_2"] = "Make Sheet (30x10x.01) {3 cc}"
		L["sheet_3"] = "Make Sheet (30x20x.01) {6 cc}"
		L["sheet_4"] = "Make Sheet (30x30x.01) {9 cc}"
		L["sheet_5"] = "Make Sheet (62.5x62.5x4) {15625 cc}"
		for(var/t in L)
			dat += "<A href='?src=\ref[src];make=[t]'>[L["[t]"]]<BR>"
	user << browse("<HEAD><TITLE>Autolathe Control Panel</TITLE></HEAD><TT>[dat]</TT>", "window=autolathe")
/obj/machinery/autolathe/Topic(href, href_list)
	if(usr.stat || usr.restrained()) return
	if(usr.contents:Find(src) || get_dist(src, usr) <= 1 && istype(loc, /turf))
		usr.machine = src
		if(href_list["temp"])
			temp = null
		add_fingerprint(usr)
	for(var/mob/M in viewers(1, src))
		if(M:client && M:machine == src) attack_hand(M)

/obj/machinery/ex_act(severity)
	switch(severity)
		if(1)
			del(src)
		if(2)
			if(prob(50)) del(src)
		if(3)
			if(prob(25)) del(src)





/obj/machinery/wire
/obj/machinery/injector/attackby(obj/W, mob/user)
	var/ptank = W
	if(!istype(ptank, /obj/item/weapon/tank)) return
	var/T = get_step(loc, get_dir(user, src))
	ptank:gas:turf_add(T, -1)
	add_fingerprint(user)
/obj/machinery/injector
	icon_state = "injector"; icon = 'stationobjs.dmi'
	density = 1; anchored = 1
/obj/machinery/alarm
	icon_state = "alarm:0"; icon = 'stationobjs.dmi'
/obj/machinery/alarm/process()
	var/safe = 1
	var/T = loc
	if(!istype(T, /turf)) return
	if(locate(/obj/move) in T)
		T = locate(/obj/move) in T
	var/turf_total = T:co2 + T:oxygen + T:poison + T:sl_gas + T:n2
	turf_total = max(turf_total, 1)
	var/t1 = turf_total / 3600000 * 100
	if(!(90 < t1 && t1 < 110))
		safe = 0
	t1 = T:oxygen / turf_total * 100
	if(!(20 < t1 && t1 < 30))
		safe = 0
	icon_state = "alarm:[!safe]"
/obj/machinery/alarm/indicator
	icon_state = "indicator"
	icon = 'airtunnel.dmi'
/obj/machinery/alarm/indicator/process()
	var/safe = 1
	var/T = loc
	if(!istype(T, /turf)) return
	if(locate(/obj/move) in T)
		T = locate(/obj/move) in T
	var/turf_total = T:co2 + T:oxygen + T:poison + T:sl_gas + T:n2
	turf_total = max(turf_total, 1)
	var/t1 = turf_total / 3600000 * 100
	if(!(90 < t1 && t1 < 110))
		safe = 0
	t1 = T:oxygen / turf_total * 100
	if(!(20 < t1 && t1 < 30))
		safe = 0
	icon_state = "indicator[safe]"
	SS13_airtunnel:air_stat = safe




/obj/machinery/injector/flags = 512
/obj/machinery/alarm/anchored = 1
