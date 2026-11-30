/proc/priority_announce(text, title = "", sound, type , sender_override, has_important_message)
	if(!text)
		return

	// All your text is gone. Enjoy.
	var/datum/suppression/information/I = GetCoreSuppression(/datum/suppression/information)
	if(istype(I))
		text = Gibberish(text, TRUE, I.gibberish_value)

	//All your text is gone 2.
	if(SSmaptype.maptype == "enkephalin_rush" && func_check("Information"))
		if(ROUNDTIME > 3 MINUTES)
			text = Gibberish(text, TRUE, 7)
//Don't copy this one comment. The added code is All Your Text Is Gone 2. The rest is just to guide myself. It's added at the top, blep.
