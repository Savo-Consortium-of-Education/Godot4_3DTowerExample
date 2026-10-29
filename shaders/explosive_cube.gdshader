shader_type spatial;

uniform vec4 color : source_color = vec4(1.0, 0.0, 0.0, 1.0);
uniform vec4 glow_color : source_color = vec4(1.0, 0.0, 0.0, 1.0);

uniform float glow_min = 0.5;
uniform float glow_max = 4.0;
uniform float pulse_speed = 4.0;

//render_mode unshaded;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
    ALBEDO = color.rgb;
	
	float pulse = (sin(TIME * pulse_speed) + 1.0) / 2.0;
    float strength = mix(glow_min, glow_max, pulse);
	
	EMISSION = glow_color.rgb * strength;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
