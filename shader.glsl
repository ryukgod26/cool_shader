#define PI 3.14159265358979323846
#define KEYCODE_LEFT 37
#define KEYCODE_UP   38
#define KEYCODE_RIGHT 39
#define KEYCODE_DOWN 40

float keyDown(int keyCode) {
	return textureLod(iChannel2, vec2((float(keyCode) + 0.5) / 256., .5/3.), 0.0).r;   
}

float keyPress(int keyCode) {
	return textureLod(iChannel2, vec2((float(keyCode) + 0.5) / 256., 1.5/3.), 0.0).r;   
}

vec3 pal( in float t)
{
    vec3 a = vec3(0.808, 0.460, 0.808);
    vec3 b = vec3(-0.746, -0.204, -0.963);
    vec3 c = vec3(1.723, 1.380, 1.380);
    vec3 d = vec3(0.857, -1.943, -1.323);
    
    
    return a + b*cos( 6.28318*(c*t+d) );
}
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    
    vec2 uv = (2.0 * fragCoord.xy - iResolution.xy)/iResolution.y;

  //  uv.x -= iResolution.x / iResolution.y;
    uv = (fract(uv) *2.0) - 1.0;

    float d = length(uv);
    
    
    d= sin(d - 8. + iTime) / 8.;
//d -= 0.5;
d = abs(d);
d = smoothstep(0.0,0.1,d);
  
    vec3 col = pal(d+iTime);
    if(keyDown(KEYCODE_LEFT) > 0.){
   col += sin(iTime);
    }
    else if(keyDown(KEYCODE_RIGHT) > 0.){
   col -= sin(iTime);
    }
    else if(keyDown(KEYCODE_UP) > 0.){
    col *= sin(iTime);
    }
    else if(keyDown(KEYCODE_DOWN) > 0.){
    col /= sin(iTime);
    
    }
    fragColor = vec4(col,1.0);
}
