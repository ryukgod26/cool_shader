vec3 pal( in float t)
{
    vec3 a = vec3(0.500, 0.558 ,0.498);
    vec3 b = vec3(0.418, -0.302 ,-0.302);
    vec3 c = vec3(1.058, 1.388, 1.000);
    vec3 d = vec3(0.000, 0.333, 0.667);
    
    
    return a + b*cos( 6.28318*(c*t+d) );
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    
    vec2 uv = (2.0 * fragCoord.xy - iResolution.xy)/iResolution.y;

  //  uv.x -= iResolution.x / iResolution.y;
    uv = fract(uv);
    uv *= 2.0;
    uv -= 1.0;
    float d = length(uv);
    
    
    d= sin(d - 8. + iTime) / 8.;
//d -= 0.5;
d = abs(d);
d = smoothstep(0.0,0.1,d);
  
    vec3 col = pal(d);
    fragColor = vec4(col,1.0);
}
