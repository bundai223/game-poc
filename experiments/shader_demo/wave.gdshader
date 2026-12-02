shader_type spatial;
render_mode unshaded;

uniform float amplitude : hint_range(0.0, 0.4) = 0.0;
uniform vec4 tint : source_color = vec4(0.9, 0.55, 0.25, 1.0);

void vertex() {
	VERTEX.y += amplitude * sin(6.0 * VERTEX.x + TAU * TIME);
}

void fragment() {
	float facing = 0.35 + 0.65 * max(normalize(NORMAL).z, 0.0);
	vec2 tile = floor(UV * vec2(16.0, 8.0));
	float checker = mix(0.55, 1.0, mod(tile.x + tile.y, 2.0));
	ALBEDO = tint.rgb * facing * checker;
}
