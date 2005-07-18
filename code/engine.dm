/turf/station/engine
	icon = 'engine.dmi'
/area/engine
/area/decontamination
/area/medical
/area/airintake
/area/engine_access
/area/oxygen_storage
/turf/station/engine/attack_paw(mob/user)
	return attack_hand(user)
/turf/station/engine/attack_hand(mob/user)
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
/area/testlab1
/area/testlab2
/turf/station/engine/floor/ex_act(severity)
	switch(severity)
		if(1)
			del(src)
		if(2)
			if(prob(50))
				del(src)
/turf/station/engine/floor
	icon_state = "floor"
	updatecell = 1
/datum/engine_eject
	var/status = 0
	var/resetting
	var/timeleft = 60
/datum/engine_eject/proc/ejectstart()
	if(!status)
		if(timeleft <= 0) timeleft = 60
		world << "\red<B>Alert: Ejection Sequence for Engine Module has been engaged.</B>"
		world << "\red<B>Ejection Time in T-[timeleft] seconds!</B>"
		resetting = 0
		var/engine = locate(/area/engine)
		engine:icon = 'alert.dmi'
		if(!engine:icon_state) engine:icon_state = "red"
		else engine:icon_state = "blue-red"
		status = 1
		for(var/obj/machinery/computer/engine/E in world)
			E:icon_state = "engaging"
		spawn(0) countdown()
/datum/engine_eject/proc/resetcount()
	if(!status)
		resetting = 1
	sleep(50)
	if(resetting)
		timeleft = 60
		world << "\red<B>Alert: Ejection Sequence Countdown for Engine Module has been reset.</B>"
/datum/engine_eject/proc/countdone()
	status = -1
	var/area/engine = locate(/area/engine)
	engine:icon = 'alert.dmi'
	engine:icon_state = null
	var/A = locate(/area/engine)
	for(var/turf/T as turf in A)
		var/S = new T:type(locate(T:x, T:y, 8))
		for(var/atom/movable/AM in T)
			AM:loc = S
			S:oxygen = T:oxygen
			S:oldoxy = T:oldoxy
			S:tmpoxy = T:tmpoxy

			S:poison = T:poison
			S:oldpoison = T:oldpoison
			S:tmppoison = T:tmppoison

			S:co2 = T:co2
			S:oldco2 = T:oldco2
			S:tmpco2 = T:tmpco2

			S:sl_gas = T:sl_gas
			S:osl_gas = T:osl_gas
			S:tsl_gas = T:tsl_gas

			S:n2 = T:n2
			S:on2 = T:on2
			S:tn2 = T:tn2
		A:contents += S
		var/P = new T:type(locate(T:x, T:y, T:z))
		var/D = locate(/area/dummy)
		D:contents += P
		del(T)
	world << "\red<B>Engine Ejected!</B>"
	for(var/obj/machinery/computer/engine/E in world)
		E:icon_state = "engaged"
/datum/engine_eject/proc/stopcount()
	if(status > 0)
		status = 0
		world << "\red<B>Alert: Ejection Sequence for Engine Module has been disengaged!</B>"
		var/area/engine = locate(/area/engine)
		engine:icon = 'alert.dmi'
		if(engine:icon_state == "blue-red") engine:icon_state = "blue"
		else engine:icon_state = null
		for(var/obj/machinery/computer/engine/E in world)
			E:icon_state = null
/datum/engine_eject/proc/countdown()
	if(src.timeleft <= 0)
		spawn(0) src.countdone()
		return
	if(status > 0)
		timeleft--
		if(timeleft <= 15 || timeleft == 30)
			world << "\red<B>[timeleft] seconds until engine ejection.</B>"
		spawn(10) countdown()
/obj/machinery/computer/engine
	var/temp
	icon = 'enginecomputer.dmi'
/area/testlab3
/obj/machinery/computer/engine/ex_act(severity)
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
/area/testlab4
/area/toolstorage
/obj/machinery/computer/engine/New()
	if(!engine_eject_control)
		engine_eject_control = new /datum/engine_eject()
	..()
/area/medicalstorage
/obj/machinery/computer/engine/attack_paw(mob/user)
	return attack_hand(user)
/obj/machinery/computer/engine/attack_hand(mob/user)
	user:machine = src
	var/dat
	if(temp)
		dat = "<TT>[temp]</TT><BR><BR><A href='?src=\ref[src];temp=1'>Clear Screen</A>"
	else
		if(engine_eject_control:status == 0)
			dat = {"<B>Engine Ejection Module</B><HR>
Status: Docked<BR>
<BR>
Countdown: [engine_eject_control:timeleft]/60 <A href='?src=\ref[src];reset=1'>\[Reset\]</A><BR>
<BR>
<A href='?src=\ref[src];eject=1'>Eject Engine</A><BR>
<BR>
<A href='?src=\ref[user];mach_close=computer'>Close</A>"}
		else if(engine_eject_control:status == 1)
			dat = {"<B>Engine Ejection Module</B><HR>
Status: Ejecting<BR>
<BR>
Countdown: [engine_eject_control:timeleft]/60 \[Reset\]<BR>
<BR>
<A href='?src=\ref[src];stop=1'>Stop Ejection</A><BR>
<BR>
<A href='?src=\ref[user];mach_close=computer'>Close</A>"}
		else
			dat = {"<B>Engine Ejection Module</B><HR>
Status: Ejected<BR>
<BR>
Countdown: N/60 \[Reset\]<BR>
<BR>
Engine Ejected!<BR>
<BR>
<A href='?src=\ref[user];mach_close=computer'>Close</A>"}
	user << browse(dat, "window=computer;size=400x500")
/obj/machinery/computer/engine/process()
	for(var/mob/M in viewers(1, src))
		if(M:client && M:machine == src) attack_hand(M)
/obj/machinery/computer/engine/Topic(href, href_list)
	if(!istype(usr, /mob/human) && (!ticker || ticker && ticker:mode != "monkey"))
		usr << "\red You don't have the dexterity to do this!"
		return
	if(usr.stat || usr.restrained()) return
	if(usr.contents:Find(src) || get_dist(src, usr) <= 1 && istype(loc, /turf))
		usr.machine = src
		if(href_list["eject"])
			if(engine_eject_control:status == 0)
				temp = "Eject Engine?<BR><BR><A href='?src=\ref[src];eject2=1'>Yes</A><BR><A href='?src=\ref[src];temp=1'>No</A>"
		else if(href_list["eject2"])
			if(engine_eject_control:status == 0)
				engine_eject_control:ejectstart()
				temp = null
		else if(href_list["stop"])
			if(engine_eject_control:status > 0)
				temp = "Stop Ejection?<BR><BR><A href='?src=\ref[src];stop2=1'>Yes</A><BR><A href='?src=\ref[src];temp=1'>No</A>"
		else if(href_list["stop2"])
			if(engine_eject_control:status > 0)
				engine_eject_control:stopcount()
				temp = null
		else if(href_list["reset"])
			if(engine_eject_control:status == 0)
				engine_eject_control:resetcount()
		else if(href_list["temp"])
			temp = null
		add_fingerprint(usr)
		for(var/mob/M in viewers(1, src))
			if(M:client && M:machine == src) attack_hand(M)

/area/control_room
/area/controlaccess
/area/sleep_area
/area/crew_quarters
/area/lounge
/area/airtunnel1
/area/hallways
/area/hallways/loungehall
/area/hallways/eastairlock
/area/hallways/labaccess
/area/hallways/centralhall
/area/start
/area/supply_station
