if detected {
	alarm_set(0, 30);
	visible = true;
	detected = false;
	alpha = 1;
}

alpha -= alpha_decay;