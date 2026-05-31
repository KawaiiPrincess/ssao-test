shader_type spatial;

global uniform sampler2D ssao_buffer;

void fragment() {
	float ssao_tex = 1.0 - texture(ssao_buffer, SCREEN_UV).x;
	IRRADIANCE = vec4(0.0,0.0,0.0,ssao_tex);
}
