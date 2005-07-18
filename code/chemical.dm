
/datum/chemical/pathogen/proc/process(obj/source)
/datum/chemical/pathogen
	var/amount = 0
	var/structure_id
/datum/chemical/pathogen/blood
	var/antibodies
	var/antigens
	var/has_oxygen
	var/has_co
/datum/chemical/pathogen/virus
/datum/chemical/pathogen/antibody
	var/tar_struct
	var/a_style







/obj/item/weapon/organ/proc/process()
/obj/item/weapon/organ/proc/receive_chem(obj/chemical)
/obj/item/weapon/organ
	var/owner
/obj/item/weapon/organ/internal
/obj/item/weapon/organ/internal/throat
	var/lungs
	var/stomach
/obj/item/weapon/organ/internal/lungs
	var/lungs = 3
	var/throat
	var/blood_vessels
/obj/item/weapon/organ/internal/heart
/obj/item/weapon/organ/internal/blood_vessels
	var/heart
	var/lungs
	var/kidneys
/obj/item/weapon/organ/internal/excretory
	var/excretory = 7
	var/blood_vessels
/obj/item/weapon/organ/internal/stomach
	var/intestines
/obj/item/weapon/organ/internal/intestines
	var/intestines = 3
	var/blood_vessels
/obj/item/weapon/organ/internal/immune_system
	var/blood_vessels
	var/isys
/obj/item/weapon/organ/internal/brain
	var/head









/obj/item/weapon/organ/external/proc/take_damage(brute, burn)
	if(brute <= 0 && burn <= 0) return 0
	if(brute_dam + burn_dam + brute + burn < max_damage)
		brute_dam += brute
		burn_dam += burn
	else
		var/mob/can_inflict = max_damage - (brute_dam + burn_dam)
		if(can_inflict)
			if(brute > 0 && burn > 0)
				var/ratio = brute / (brute + burn)
				brute_dam += ratio * can_inflict
				burn_dam += (1 - ratio) * can_inflict
			else if(brute > 0)
				brute_dam += brute
			else
				burn_dam += burn
		else return 0
	return update_icon()
/obj/item/weapon/organ/external/proc/heal_damage(brute, burn)
	brute_dam = max(0, brute_dam - brute)
	burn_dam = max(0, brute_dam - burn)
	return update_icon()
/obj/item/weapon/organ/external/proc/update_icon()
	var/n_is = "[src.r_name]0"
	if(src.burn_dam == 0)
		n_is = "0[n_is]"
	else if(src.burn_dam < src.max_damage * 0.25 / 2)
		n_is = "1[n_is]"
	else if(src.burn_dam < src.max_damage * 0.75 / 2)
		n_is = "2[n_is]"
	else
		n_is = "3[n_is]"
	if(brute_dam == 0)
		n_is = "0[n_is]"
	else if(brute_dam < max_damage * 0.25 / 2)
		n_is = "1[n_is]"
	else if(brute_dam < max_damage * 0.75 / 2)
		n_is = "2[n_is]"
	else
		n_is = "3[n_is]"
	if(n_is != d_i_state)
		d_i_state = n_is
		return 1
	else return 0








/obj/item/weapon/organ/external
	var/d_i_state = ""; var/brute_dam = 0; var/burn_dam = 0; var/bandaged = 0
	var/max_damage = 0; var/r_name = "chest"; var/wound_size = 0; var/max_size = 0; icon = 'human.dmi'
/obj/item/weapon/organ/internal/liver
	var/intestines
	var/blood_vessels
/obj/item/weapon/organ/external/head
	icon_state = "head"
	r_name = "head"
	max_damage = 100
	d_i_state = "00head0"
/obj/item/weapon/organ/external/chest
	icon_state = "chest"
	r_name = "chest"
	max_damage = 100
	d_i_state = "00chest0"
/obj/item/weapon/organ/external/diaper
	icon_state = "diaper"
	r_name = "diaper"
	max_damage = 90
	d_i_state = "00diaper0"
/obj/item/weapon/organ/external/l_leg
	icon_state = "l_leg"
	r_name = "l_leg"
	max_damage = 40
	d_i_state = "00l_leg0"
/obj/item/weapon/organ/external/r_leg
	icon_state = "r_leg"
	r_name = "r_leg"
	max_damage = 40
	d_i_state = "00r_leg0"
/obj/item/weapon/organ/external/l_foot
	icon_state = "l_foot"
	r_name = "l_foot"
	max_damage = 20
	d_i_state = "00l_foot0"
/obj/item/weapon/organ/external/r_foot
	icon_state = "r_foot"
	r_name = "r_foot"
	max_damage = 20
	d_i_state = "00r_foot0"
/obj/item/weapon/organ/external/l_arm
	icon_state = "l_arm"
	r_name = "l_arm"
	max_damage = 40
	d_i_state = "00l_arm0"
/obj/item/weapon/organ/external/r_arm
	icon_state = "r_arm"
	r_name = "r_arm"
	max_damage = 40
	d_i_state = "00r_arm0"
/obj/item/weapon/organ/external/l_hand
	icon_state = "l_hand"
	r_name = "l_hand"
	max_damage = 20
	d_i_state = "00l_hand0"
/obj/item/weapon/organ/external/r_hand
	icon_state = "r_hand"
	r_name = "r_hand"
	max_damage = 20
	d_i_state = "00r_hand0"
/datum/chemical
/datum/chemical/proc/react(obj/S)
/atom/movable/layer = 3
/datum/chemical/proc/react_organ(obj/O)
/datum/chemical/proc/injected(mob/M, zone = "body")
/datum/chemical
	var/moles = 0
	var/molarmass = 18
	var/density = 1; var/chem_formula = "H2O"
	var/name = "water-l"
/datum/chemical/proc/copy_data(C)
	C:molarmass = src.molarmass
	C:density = density
	C:chem_formula = chem_formula
/datum/chemical/proc/return_property(property)
	switch(property)
		if("moles")
			return src.moles
		if("mass")
			return moles * molarmass
		if("density")
			return density
		if("volume")
			return moles * molarmass / density



/datum/chemical/pl_coag
	name = "antipla-l"
	molarmass = 176
/datum/chemical/pl_coag/react(obj/S)
	var/C = S:chemicals["plasma-l"]
	if(istype(C, /datum/chemical/l_plas))
		if(C:moles < moles)
			moles -= C:moles
			var/W = S:chemicals["waste-l"]
			if(istype(W, /datum/chemical/waste))
				W:moles += C:moles
			else
				W = new /datum/chemical/waste()
				S:chemicals["waste-l"] = W
				W:moles += C:moles
			del(C)
		else
			C:moles -= moles
			var/W = S:chemicals["waste-l"]
			if(istype(W, /datum/chemical/waste))
				W:moles += moles
			else
				W = new /datum/chemical/waste()
				S:chemicals["waste-l"] = W
				W:moles += moles
			moles = 0
		if(moles <= 0)
			del(src)
/datum/chemical/pl_coag/injected(mob/M, zone)
	var/volume = return_property("volume")
	switch(zone)
		if("eye")
			M:eye_stat -= volume * 2
			M:eye_stat = max(0, M:eye_stat)
		else
			if(M:health >= 0)
				if(volume * 4 >= M:toxloss)
					M:toxloss = 0
				else
					M:toxloss -= volume * 4
			M:antitoxs += volume * 180
			M:health = 100 - M:oxyloss - M:toxloss - M:fireloss - M:bruteloss
/datum/chemical/l_plas
	name = "plasma-l"
	molarmass = 154
/datum/chemical/l_plas/injected(mob/M, zone)
	var/volume = return_property("volume")
	switch(zone)
		if("eye")
			M:eye_stat += volume * 5
			M:eye_blurry += volume * 3
			if(M:eye_stat >= 20)
				M << "\red Your eyes start to burn badly!"
				M:disabilities |= 1
				if(prob(M:eye_stat - 20 + 1))
					M << "\red You go blind!"
					M:sdisabilities |= 1
		else
			M:plasma += volume * 6
			for(var/obj/item/weapon/implant/tracking/T in M)
				M:plasma += 1
				del(T)
/datum/chemical/s_tox
	name = "sleeptox-l"
	molarmass = 45
/datum/chemical/s_tox/injected(mob/M, zone)
	var/volume = return_property("volume")
	switch(zone)
		if("eye")
			M:eye_blind += volume * 10
			M:eye_blurry += volume * 15
		else
			M:paralysis += volume * 12
			M:stat = 1
/datum/chemical/epil
	molarmass = 230
	name = "EPILremedy-l"
/datum/chemical/epil/injected(mob/M, zone)
	var/volume = return_property("volume")
	switch(zone)
		if("eye")
			M:eye_blind += volume * 5
			M:eye_stat += volume * 2
			M:eye_blurry += volume * 20
			if(M:eye_stat >= 20)
				M << "\red Your eyes start to burn badly!"
				M:disabilities |= 1
				if(prob(M:eye_stat - 20 + 1))
					M << "\red You go blind!"
					M:sdisabilities |= 1
		else
			M:r_epil += volume * 60
/datum/chemical/ch_cou
	molarmass = 270
	name = "CCSremedy-l"
/datum/chemical/ch_cou/injected(mob/M, zone)
	var/volume = return_property("volume")
	switch(zone)
		if("eye")
			M:eye_blind += volume * 2
			M:eye_stat += volume * 3
			M:eye_blurry += volume * 20
			if(M:eye_stat >= 20)
				M << "\red Your eyes start to burn badly!"
				M:disabilities |= 1
				if(prob(M:eye_stat - 20 + 1))
					M << "\red You go blind!"
					M:sdisabilities |= 1
			else
				M:disabilities &= 65534
		else
			M:r_ch_cou += volume * 60
/datum/chemical/rejuv
	molarmass = 97
	name = "rejuv-l"
/datum/chemical/rejuv/injected(mob/M, zone)
	var/volume = return_property("volume")
	switch(zone)
		if("eye")
			M:eye_stat -= volume * 5
			M:eye_blurry += volume * 5
			M:eye_stat = max(0, M:eye_stat)
		else
			M:rejuv += volume * 3
			if(M:paralysis)
				M:paralysis = 3
			if(M:weakened)
				M:weakened = 3
			if(M:stunned)
				M:stunned = 3





























/datum/chemical/water
	molarmass = 18
	name = "water-l"
/datum/chemical/waste
	name = "waste-l"
	molarmass = 200
/obj/substance/proc/leak(turf)
/atom/movable/layer = 3

/obj/substance/chemical
	var/maximum
	var/mob/chemicals = list()









/obj/substance/chemical/proc/volume()
	var/amount = 0
	for(var/item in chemicals)
		var/C = chemicals[item]
		if(istype(C, /datum/chemical)) amount += C:return_property("volume")
	return amount
/obj/substance/chemical/proc/split(amount)
	var/S = new /obj/substance/chemical(null)
	var/tot_volume = volume()
	if(amount > tot_volume)
		amount = tot_volume
		for(var/item in src.chemicals)
			var/C = chemicals[item]
			if(istype(C, /datum/chemical))
				S:chemicals[item] = C
				chemicals[item] = null
		return S
	else if(tot_volume <= 0)
		return S
	else
		for(var/item in src.chemicals)
			var/C = chemicals[item]
			if(istype(C, /datum/chemical))
				var/datum/chemical/N = new C:type(null)
				C:copy_data(N)
				var/amt = C:return_property("volume") * amount / tot_volume
				C:moles -= amt * C:density / C:molarmass
				if(C:moles == 0) del(C)
				N:moles += amt * N:density / N:molarmass
				S:chemicals["[N:name]"] = N
		return S
/obj/substance/chemical/Del()
	for(var/item in src.chemicals)
		del(chemicals[item])
	..()
/obj/substance/chemical/proc/transfer_from(obj/S, amount)
	var/volume = volume()
	var/s_volume = S:volume()
	if(amount > s_volume) amount = s_volume
	if(maximum)
		if(amount > maximum - volume)
			amount = maximum - volume
	if(amount >= s_volume)
		for(var/item in S:chemicals)
			var/C = S:chemicals[item]
			if(istype(C, /datum/chemical))
				var/N
				N = chemicals[item]
				if(!N)
					N = new C:type(null)
					C:copy_data(N)
				N:moles += C:moles
				del(C)
	else
		var/obj/substance/chemical/U = S:split(amount)
		for(var/item in U:chemicals)
			var/C = U:chemicals[item]
			if(istype(C, /datum/chemical))
				var/N = chemicals[item]
				if(!N)
					N = new C:type(null)
					C:copy_data(N)
					chemicals[item] = N
				N:moles += C:moles
				del(C)
		del(U)

	var/C
	for(var/t in chemicals)
		C = chemicals["[t]"]
		if(istype(C, /datum/chemical)) C:react(src)

	return amount
/obj/substance/chemical/proc/transfer_mob(mob/M, amount)
	if(!ismob(M)) return
	var/S = split(amount)

	for(var/item in S:chemicals)
		var/C = S:chemicals[item]
		if(istype(C, /datum/chemical)) C:injected(M)
	del(S)
/obj/substance/chemical/proc/dropper_mob(mob/M, amount)
	if(!ismob(M)) return
	var/S = split(amount)

	for(var/item in S:chemicals)
		var/C = S:chemicals[item]
		if(istype(C, /datum/chemical)) C:injected(M, "eye")
	del(S)
















































































































































/obj/substance/gas
	var/temperature = 20
	var/co2 = 0
	var/n2 = 0
	var/oxygen = 0
	var/plasma = 0
	var/sl_gas = 0
	var/maximum = -1
/obj/substance/gas/leak(turf/T)
	turf_add(T, co2 + oxygen + plasma)









/obj/substance/gas/proc/tot_gas()
	return co2 + oxygen + plasma + sl_gas + n2
/obj/substance/gas/proc/transfer_from(obj/target, amount)
	if(!istype(target, /obj/substance/gas) || !amount) return
	var/t1 = target:co2 + target:oxygen + target:plasma + target:sl_gas + target:n2
	if(!t1) return
	if(amount > t1) amount = t1
	var/t2 = co2 + oxygen + plasma + sl_gas + n2
	if(amount < 0)
		amount = t1
	if(maximum > 0 && maximum - t2 < amount)
		amount = maximum - t2









	var/t_oxy = amount * target:oxygen / t1
	var/t_pla = amount * target:plasma / t1
	var/t_co2 = amount * target:co2 / t1
	var/t_sl_gas = amount * target:sl_gas / t1
	var/t_n2 = amount * target:n2 / t1

	var/t3 = t1 + t2
	var/t4 = t2 * temperature
	var/t5 = t1 * target:temperature
	if(t3 > 0) temperature = (t4 + t5) / t3

	co2 += t_co2
	oxygen += t_oxy
	plasma += t_pla
	sl_gas += t_sl_gas
	n2 += t_n2

	target:oxygen -= t_oxy
	target:co2 -= t_co2
	target:plasma -= t_pla
	target:sl_gas -= t_sl_gas
	target:n2 -= t_n2
/obj/substance/gas/proc/clear()
	oxygen = 0
	plasma = 0
	co2 = 0
	sl_gas = 0
	n2 = 0
/obj/substance/gas/proc/has_gas()
	return co2 + oxygen + plasma + sl_gas + n2 > 0

/obj/substance/gas/proc/turf_add(turf/target, amount)
	if(!istype(target, /turf) && !istype(target, /obj/move) || !amount) return
	if(locate(/obj/move) in target)
		target = locate(/obj/move) in target

	var/t2 = co2 + oxygen + plasma + sl_gas + n2
	if(amount < 0)
		amount = plasma + oxygen + co2 + sl_gas + n2

	if(!t2) return

	var/t_oxy = amount * oxygen / t2
	var/t_pla = amount * plasma / t2
	var/t_co2 = amount * co2 / t2
	var/t_sl_gas = amount * sl_gas / t2
	var/t_n2 = amount * n2 / t2

	co2 -= t_co2
	oxygen -= t_oxy
	plasma -= t_pla
	sl_gas -= t_sl_gas
	n2 -= t_n2

	target:oxygen += t_oxy
	target:co2 += t_co2
	target:poison += t_pla
	target:sl_gas += t_sl_gas
	target:n2 += t_n2

	target:heat += amount * (temperature - -254.7)
	target:res_vars()

/obj/substance/gas/proc/turf_take(turf/target, amount)
	if(!istype(target, /turf) && !istype(target, /obj/move) || !amount) return
	if(locate(/obj/move) in target)
		target = locate(/obj/move) in target
	var/t1 = target:co2 + target:oxygen + target:poison + target:sl_gas + target:n2
	if(!t1) return
	var/t2 = co2 + oxygen + plasma + sl_gas + n2
	if(amount > 0)
		if(maximum > 0 && maximum - t2 < amount)
			amount = maximum - t2
	else
		amount = plasma + oxygen + co2 + sl_gas + n2
	if(amount > t1) amount = t1




















	var/turf_total = target:poison + target:oxygen + target:co2 + target:sl_gas + target:n2
	var/heat_gain = turf_total ? amount / turf_total * target:heat : 0
	var/temp_gain = turf_total ? target:heat / turf_total + -254.7 : 0

	var/t_oxy = amount * target:oxygen / t1
	var/t_pla = amount * target:poison / t1
	var/t_co2 = amount * target:co2 / t1
	var/t_sl_gas = amount * target:sl_gas / t1
	var/t_n2 = amount * target:n2 / t1

	var/t3 = t1 + t2
	var/t4 = t2 * temperature
	var/t5 = t1 * temp_gain
	if(t3 > 0) temperature = (t4 + t5) / t3
	else temperature = 0

	co2 += t_co2
	oxygen += t_oxy
	plasma += t_pla
	sl_gas += t_sl_gas
	n2 += t_n2

	target:oxygen -= t_oxy
	target:co2 -= t_co2
	target:poison -= t_pla
	target:sl_gas -= t_sl_gas
	target:n2 -= t_n2

	target:heat -= heat_gain
	target:res_vars()
/obj/substance/gas/proc/extract_toxs(turf/target)
	if(!istype(target, /turf) && !istype(target, /obj/move)) return
	if(locate(/obj/move) in target)
		target = locate(/obj/move) in target
	var/co2_diff = target:co2 - 0
	var/oxy_diff = target:oxygen - 756000
	var/no2_diff = target:sl_gas - 0
	var/n2_diff = target:n2 - 2844000
	var/plas_diff = target:poison - 0

	if(co2_diff < 0) co2_diff = 0
	if(oxy_diff < 0) oxy_diff = 0
	if(no2_diff < 0) no2_diff = 0
	if(n2_diff < 0) n2_diff = 0
	if(plas_diff < 0) plas_diff = 0

	var/turf_total = target:poison + target:oxygen + target:co2 + target:sl_gas + target:n2
	var/air_total = co2_diff + oxy_diff + no2_diff + n2_diff + plas_diff
	var/heat_gain = turf_total ? air_total / turf_total * target:heat : null
	var/temp_gain = turf_total ? target:heat / turf_total + -254.7 : 0

	co2 += co2_diff
	oxygen += oxy_diff
	sl_gas += no2_diff
	n2 += n2_diff
	plasma += plas_diff

	target:co2 -= co2_diff
	target:oxygen -= oxy_diff
	target:sl_gas -= no2_diff
	target:n2 -= n2_diff
	target:poison -= plas_diff

	var/t3 = turf_total + air_total
	var/t4 = turf_total * temperature
	var/t5 = air_total * temp_gain
	if(t3 > 0) temperature = (t4 + t5) / t3
	else temperature = 0

	target:heat -= heat_gain
	target:res_vars()

























/obj/substance/gas/proc/merge_into(obj/target)
	if(!istype(target, /obj/substance/gas)) return

	var/amount = co2 + oxygen + plasma + sl_gas + n2 + target:co2 + target:oxygen + target:plasma + target:sl_gas + target:n2
	var/t1 = (co2 + oxygen + plasma + sl_gas) * temperature
	var/t2 = (target:co2 + target:oxygen + target:plasma + target:sl_gas) * target:temperature
	if(amount > 0) temperature = (t1 + t2) / amount

	co2 += target:co2
	oxygen += target:oxygen
	plasma += target:plasma
	sl_gas += target:sl_gas
	n2 += target:n2

	target:oxygen = 0
	target:plasma = 0
	target:co2 = 0
	target:sl_gas = 0
	target:n2 = 0
