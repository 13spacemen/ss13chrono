




























































































































































































































































































































/proc/add_zero(t, u)
	while(length(t) < u)
		t = "0[t]"
	return t
/obj/bomb
	icon_state = "x"
	icon = 'screen1.dmi'
/obj/bomb/New()
	..()
	var/R = new /obj/item/weapon/assembly/r_i_ptank(loc)
	var/p3 = new /obj/item/weapon/tank/plasmatank(R)
	var/p1 = new /obj/item/weapon/radio/signaler(R)
	var/p2 = new /obj/item/weapon/igniter(R)

	R:part1 = p1
	R:part2 = p2
	R:part3 = p3

	p1:master = R
	p2:master = R
	p3:master = R

	R:status = 1
	p1:b_stat = 0
	p2:status = 1

	del(src)


















































































var/world_message = "Medical Record system is in.\nYou can also save and load your most used setup so you can quickly start playing.\nPens/Clipboards actually work. Attack the clipboard with itself for the most options.\nPaper bins can store a very large amount of paper.\nThe morgue units work very simply. Use a pen to change the label!"
/atom
	var/level = 2
	var/flags
/atom/proc/burn(fi_amount)
/atom/movable/layer = 3


/atom/movable/Move()
	var/A = loc
	. = ..()
	m_flag = 1
	if(A != loc && (A && A:z == z))
		last_move = get_dir(A, loc)

/obj/proc/throwing(t_dir, rs)
	if(throwspeed <= 1) throwing = 0
	throwspeed--
	if(rs == 0) rs = 1
	if(throwing)
		if(rs == 1)
			step(src, t_dir)
			sleep(1)
			spawn(0) throwing(t_dir, rs)
		else if(rs > 1)
			for(var/t, t < rs, t++)
				step(src, t_dir)
			sleep(10)
			spawn(0) throwing(t_dir, rs)
		else
			step(src, t_dir)
			sleep(10 / rs)
			spawn(0) throwing(t_dir, rs)
	else density = 0

/turf
	var/intact = 0
/atom/movable
	var/last_move
	var/anchored = 0
	var/weight = 0
	var/m_flag = 1
/area
	var/fire
	layer = 1
	level = null
/obj
	var/throwspeed = 0
	var/throwing = null