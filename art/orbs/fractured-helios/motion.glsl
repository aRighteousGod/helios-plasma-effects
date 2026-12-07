
float tau = 6.283185307;
float role = (particle.emitter == 0 ? 0.0 : 0.0) + (particle.emitter == 1 ? 1.0 : 0.0) + (particle.emitter == 2 ? 2.0 : 0.0) + (particle.emitter == 3 ? 3.0 : 0.0) + (particle.emitter == 4 ? 4.0 : 0.0) + (particle.emitter == 5 ? 5.0 : 0.0) + (particle.emitter == 6 ? 6.0 : 0.0) + (particle.emitter == 7 ? 7.0 : 0.0) + (particle.emitter == 8 ? 8.0 : 0.0);
float lane = mod(role,3.0);
bool vent = role >= 3.0;
float age = floor(particle.time*60.0+0.5);
float birth = mod(floor((doc.time-particle.time)*60.0+0.5),96.0);
float phase = mod(birth+age,96.0)/96.0;
float life = vent ? 18.0 : 26.0;
float u = clamp(age/life,0.0,1.0);

float a = tau*phase*2.0 + lane*tau/3.0 + 0.39*sin(3.141593*u);
float r = 0.94 + (vent ? 0.69 : 0.38)*u;
vec3 p = vec3(r*cos(a),0.56*sin(3.141593*u+lane*1.7),r*sin(a));
float yaw = 0.0;

if (vent) {
    float spread=sin(birth*0.71+lane*5.24);
    p += vec3(0.13*spread,0.11*cos(birth*0.93+lane),0.08*spread)*u*u;
}
vec3 spun = vec3(p.x*cos(yaw)+p.z*sin(yaw),p.y,-p.x*sin(yaw)+p.z*cos(yaw));
float tilt = -0.38;
vec3 target = vec3(spun.x*cos(tilt)-spun.y*sin(tilt),spun.x*sin(tilt)+spun.y*cos(tilt),spun.z);
if (role>=6.0) {

float t=clamp(age/18.0,0.0,1.0);
float lat=0.12;
float launchPhase=birth/96.0;
float angle=4.18879-0.22*sin(lat*3.1)-0.13*sin(tau*launchPhase+lat*2.0);
float longitude=angle-2.0*tau*launchPhase;
vec3 v=vec3(cos(lat)*cos(longitude),sin(lat),cos(lat)*sin(longitude));
float y=v.y*cos(0.18)-v.z*sin(0.18);
float z=v.y*sin(0.18)+v.z*cos(0.18);
target=vec3(v.x*cos(tilt)-y*sin(tilt),v.x*sin(tilt)+y*cos(tilt),z)*1.03;
float spread=(role-7.0)*0.45;
target+=vec3((0.64+spread)*t,(0.82-0.4*spread)*t-0.56*t*t,0.28*t);

}
particle.velocity = (target-particle.position)*60.0;
particle.color = vent ? vec3(0.63,0.055,0.90) : vec3(1.0,0.35,0.05);
