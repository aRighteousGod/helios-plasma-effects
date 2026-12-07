
float tau = 6.283185307;
float role = (particle.emitter == 0 ? 0.0 : 0.0) + (particle.emitter == 1 ? 1.0 : 0.0) + (particle.emitter == 2 ? 2.0 : 0.0) + (particle.emitter == 3 ? 3.0 : 0.0) + (particle.emitter == 4 ? 4.0 : 0.0) + (particle.emitter == 5 ? 5.0 : 0.0) + (particle.emitter == 6 ? 6.0 : 0.0) + (particle.emitter == 7 ? 7.0 : 0.0) + (particle.emitter == 8 ? 8.0 : 0.0);
float lane = mod(role,3.0);
bool vent = role >= 3.0;
float age = floor(particle.time*60.0+0.5);
float birth = mod(floor((doc.time-particle.time)*60.0+0.5),96.0);
float phase = mod(birth+age,96.0)/96.0;
float life = vent ? 18.0 : 26.0;
float u = clamp(age/life,0.0,1.0);

float a = tau*birth/48.0 + lane*2.33 + u*(vent ? 1.55 : 1.05);
float r = 0.96 + (vent ? 0.81 : 0.49)*u*u;
vec3 p = vec3(r*cos(a),0.18*sin(2.0*a+lane)+0.15*u,r*sin(a));
float yaw = 0.0;

if (vent) {
    float spread=sin(birth*0.71+lane*5.24);
    p += vec3(0.13*spread,0.11*cos(birth*0.93+lane),0.08*spread)*u*u;
}
vec3 spun = vec3(p.x*cos(yaw)+p.z*sin(yaw),p.y,-p.x*sin(yaw)+p.z*cos(yaw));
float tilt = -0.38;
vec3 target = vec3(spun.x*cos(tilt)-spun.y*sin(tilt),spun.x*sin(tilt)+spun.y*cos(tilt),spun.z);
if (role>=6.0) {

float t=clamp(age/24.0,0.0,1.0);
float split=max(0.0,(t-0.48)/0.52);
float kick=role==7.0 ? -0.33 : (role==8.0 ? 0.30 : 0.0);
float side=mod(floor(birth/24.0),2.0)<1.0 ? 1.0 : -1.0;
float a=-0.56+1.42*t;
float x=side*(0.78+0.93*t-0.12*t*t);
float y=-0.31+0.42*sin(a*2.1)+0.39*t*t+kick*split*split;
target=vec3(x,y,0.65-0.22*t);

}
particle.velocity = (target-particle.position)*60.0;
particle.color = vent ? vec3(0.63,0.055,0.90) : vec3(1.0,0.35,0.05);
