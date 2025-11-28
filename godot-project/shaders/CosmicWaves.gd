[shader]

uniform float wave_offset : hint_range(0, 10) = 0.0
uniform float wave_speed : hint_range(0.1, 2) = 0.5

void fragment() {
	vec2 uv = UV;
	
	// Create wave pattern
	float wave1 = sin(uv.x * 10.0 + wave_offset * wave_speed) * 0.1;
	float wave2 = cos(uv.y * 8.0 - wave_offset * wave_speed * 0.7) * 0.1;
	float wave3 = sin((uv.x + uv.y) * 6.0 + wave_offset * wave_speed * 1.3) * 0.05;
	
	float combined_wave = wave1 + wave2 + wave3;
	
	// Base cosmic color
	vec3 base_color = vec3(0.02, 0.01, 0.08);
	
	// Add wave color variation
	vec3 wave_color = vec3(0.1, 0.05, 0.2) * (combined_wave + 1.0) * 0.5;
	
	// Add stars
	float star_noise = fract(sin(dot(uv * 100.0, vec2(12.9898, 78.233))) * 43758.5453);
	float stars = step(0.995, star_noise) * 0.5;
	
	vec3 final_color = base_color + wave_color + vec3(stars);
	
	COLOR = vec4(final_color, 1.0);
}