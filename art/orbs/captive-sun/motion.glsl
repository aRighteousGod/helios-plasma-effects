
float tau = 6.283185307;
float role = (particle.emitter == 0 ? 0.0 : 0.0) + (particle.emitter == 1 ? 1.0 : 0.0) + (particle.emitter == 2 ? 2.0 : 0.0) + (particle.emitter == 3 ? 3.0 : 0.0) + (particle.emitter == 4 ? 4.0 : 0.0) + (particle.emitter == 5 ? 5.0 : 0.0) + (particle.emitter == 6 ? 6.0 : 0.0) + (particle.emitter == 7 ? 7.0 : 0.0) + (particle.emitter == 8 ? 8.0 : 0.0);
float lane = mod(role,3.0);
bool vent = role >= 3.0;
float age = floor(particle.time*60.0+0.5);
float birth = mod(floor((doc.time-particle.time)*60.0+0.5),96.0);
float phase = mod(birth+age,96.0)/96.0;
float life = vent ? 18.0 : 26.0;
float u = clamp(age/life,0.0,1.0);

float a = mix(-0.69,0.78,u) + lane*0.07;
float r = 0.94 + (0.46 + lane*0.12)*sin(3.141593*u);
vec3 p = vec3(sin(a)*r, cos(a)*r, 0.19 + 0.20*sin(u*3.141593));
if (vent) { float d = max(0.0,u-0.42); p += vec3(d*1.14,d*0.12,d*0.20); }
float yaw = tau*phase + 0.4;

if (vent) {
    float spread=sin(birth*0.71+lane*5.24);
    p += vec3(0.13*spread,0.11*cos(birth*0.93+lane),0.08*spread)*u*u;
}
vec3 spun = vec3(p.x*cos(yaw)+p.z*sin(yaw),p.y,-p.x*sin(yaw)+p.z*cos(yaw));
float tilt = -0.38;
vec3 target = vec3(spun.x*cos(tilt)-spun.y*sin(tilt),spun.x*sin(tilt)+spun.y*cos(tilt),spun.z);
if (role>=6.0) {

float travel = clamp(age/7.0,0.0,1.0);
float launchAngle = mix(-0.60,0.02,travel);
float r = 0.96 + 0.50*sin(1.570796*travel);
vec3 root = vec3(sin(launchAngle)*r,cos(launchAngle)*r,0.24+0.19*travel);
float release = max(0.0,age-7.0)/16.0;
float split = max(0.0,age-12.0)/11.0;
float kick = role==7.0 ? -0.34 : (role==8.0 ? 0.30 : 0.0);
vec3 v = vec3(root.x*cos(yaw)+root.z*sin(yaw),root.y,-root.x*sin(yaw)+root.z*cos(yaw));
target=vec3(v.x*cos(tilt)-v.y*sin(tilt),v.x*sin(tilt)+v.y*cos(tilt),v.z);
target += vec3(-1.06*release+kick*split,0.29*sin(3.141593*release)+kick*split,0.14*release);

}
particle.velocity = (target-particle.position)*60.0;
particle.color = vent ? vec3(0.63,0.055,0.90) : vec3(1.0,0.35,0.05);
