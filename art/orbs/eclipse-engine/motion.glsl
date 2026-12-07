
float tau = 6.283185307;
float role = (particle.emitter == 0 ? 0.0 : 0.0) + (particle.emitter == 1 ? 1.0 : 0.0) + (particle.emitter == 2 ? 2.0 : 0.0) + (particle.emitter == 3 ? 3.0 : 0.0) + (particle.emitter == 4 ? 4.0 : 0.0) + (particle.emitter == 5 ? 5.0 : 0.0) + (particle.emitter == 6 ? 6.0 : 0.0) + (particle.emitter == 7 ? 7.0 : 0.0) + (particle.emitter == 8 ? 8.0 : 0.0);
float lane = mod(role,3.0);
bool vent = role >= 3.0;
float age = floor(particle.time*60.0+0.5);
float birth = mod(floor((doc.time-particle.time)*60.0+0.5),96.0);
float phase = mod(birth+age,96.0)/96.0;
float life = vent ? 18.0 : 26.0;
float u = clamp(age/life,0.0,1.0);

float a = mix(-0.72,1.0,u);
float r = 0.96 + (0.30 + lane*0.15)*sin(3.141593*u);
vec3 p = vec3(cos(a)*r,sin(a)*r,0.06+0.31*sin(3.141593*u));
if (vent) { p.y += (u-0.5)*0.8; p.x += 0.19*u*u; }
float yaw = 0.39*sin(tau*phase)+0.2;

if (vent) {
    float spread=sin(birth*0.71+lane*5.24);
    p += vec3(0.13*spread,0.11*cos(birth*0.93+lane),0.08*spread)*u*u;
}
vec3 spun = vec3(p.x*cos(yaw)+p.z*sin(yaw),p.y,-p.x*sin(yaw)+p.z*cos(yaw));
float tilt = -0.38;
vec3 target = vec3(spun.x*cos(tilt)-spun.y*sin(tilt),spun.x*sin(tilt)+spun.y*cos(tilt),spun.z);
if (role>=6.0) {

float t = clamp(age/23.0,0.0,1.0);
float reach = 0.50 + 0.62*cos(tau*phase+0.04);
float lineX = 1.04 - 1.42*reach*sin(3.141593*t);
float lineY = 0.71-1.48*t + 0.17*sin(tau*t+tau*phase);
lineX += (role-6.0)*0.028;
float depth = sqrt(max(0.012,1.0-lineX*lineX-lineY*lineY));
target = vec3(lineX,lineY,depth+0.105);

}
particle.velocity = (target-particle.position)*60.0;
particle.color = vent ? vec3(0.63,0.055,0.90) : vec3(1.0,0.35,0.05);
