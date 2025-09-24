vec3 pal( in float t)
{
    vec3 a = vec3(0.500, 0.500, 0.500);
    vec3 b = vec3(0.662, 0.810, 0.810);
    vec3 c = vec3(0.920, 0.920, 0.920);
    vec3 d = vec3(0.188, 0.522, 0.855);
    
    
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
    fragColor = vec4(col,1.0);
}
