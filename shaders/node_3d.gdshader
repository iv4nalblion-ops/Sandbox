shader_type spatial;
uniform float _amount :  hint_range(0.0, 1.0, 0.1);
uniform float _Time : hint_range(0.0, 1.0, 0.1);
uniform float _Noise_Time :hint_range(0.0, 10, 0.1);
uniform bool _stripes = true;

float _cicruloProcedural(vec2 uv){
	vec2 _uv_preparada =  uv * vec2(1.0,2.0);
	_uv_preparada.y -= TIME * 1.0;
	vec2 _uv_tileada = fract(_uv_preparada);
	float d;
	if (!_stripes) {
	 d = distance(_uv_tileada,vec2(0.5));
	}
	else {
	 d = fract(_uv_tileada.y); 
	}
	
	float output = step(d,0.2);
	
	return output;
	
}

void vertex() {
float mascara = _cicruloProcedural(UV);


VERTEX += NORMAL* _amount * mascara;


	// Called for every vertex the material is visible on.
}

void fragment() {
	
float d =_cicruloProcedural(UV);
ALBEDO = vec3(0.5);
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
