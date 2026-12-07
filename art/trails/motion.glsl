
float tick=floor(doc.time*60.+.5)-2.;
float tau=6.2831853,pi=3.14159265;
float phase=tau*mod(tick,24.)/24.;
float t=clamp(tick/23.,0.,1.);
uint seed=uint(particle.id);uint word=0u;
seed=seed*747796405u+2891336453u;word=((seed>>((seed>>28u)+4u))^seed)*277803737u;float u=float(((word>>22u)^word)>>8u)/16777216.;
seed=seed*747796405u+2891336453u;word=((seed>>((seed>>28u)+4u))^seed)*277803737u;float h=float(((word>>22u)^word)>>8u)/16777216.;
seed=seed*747796405u+2891336453u;word=((seed>>((seed>>28u)+4u))^seed)*277803737u;float j=float(((word>>22u)^word)>>8u)/16777216.;
seed=seed*747796405u+2891336453u;word=((seed>>((seed>>28u)+4u))^seed)*277803737u;float k=float(((word>>22u)^word)>>8u)/16777216.;
seed=seed*747796405u+2891336453u;word=((seed>>((seed>>28u)+4u))^seed)*277803737u;float q=float(((word>>22u)^word)>>8u)/16777216.;
seed=seed*747796405u+2891336453u;word=((seed>>((seed>>28u)+4u))^seed)*277803737u;float m=float(((word>>22u)^word)>>8u)/16777216.;

bool accent=q>.49;
vec2 p=vec2(0.);
vec3 low=vec3(0.),mid=vec3(.5),hot=vec3(1.);
float r=.012+.015*pow(k,4.);float heat=.50+.28*m;
if(particle.emitter==0){low=vec3(0.470000,0.055000,0.300000);mid=vec3(1.000000,0.360000,0.090000);hot=vec3(1.000000,0.880000,0.510000);if(accent){

float lane=floor(h*3.); float tip=.12+.21*lane;
float bead=pow(u,.62); float arc=(1.-bead);
p=vec2(-.13+.18*lane+arc*.20, .27-tip-.42*t*t+.24*arc*arc);
r*=.60+2.7*pow(bead,5.); heat+=.23*bead;

}}
if(particle.emitter==1){low=vec3(0.230000,0.070000,0.390000);mid=vec3(0.960000,0.170000,0.600000);hot=vec3(1.000000,0.760000,0.890000);if(accent){

float a=1.12+3.90*u+.27*t; float rim=.30+.09*t;
p=vec2(.10+rim*cos(a),.84*rim*sin(a));
r*=.48+1.22*sin(pi*u); heat+=.16*(1.-u);

}}
if(particle.emitter==2){low=vec3(0.480000,0.110000,0.040000);mid=vec3(1.000000,0.480000,0.045000);hot=vec3(1.000000,0.930000,0.540000);if(accent){

float a=-.86+2.65*u+.30*t;
p=vec2(-.35+.57*u+.13*cos(a),-.14+.35*sin(a)-.18*u*u);
r*=.38+1.65*pow(1.-u,.75); heat+=.18*(1.-u);

}}
if(particle.emitter==3){low=vec3(0.300000,0.075000,0.310000);mid=vec3(0.980000,0.240000,0.300000);hot=vec3(1.000000,0.820000,0.580000);if(accent){

float lane=floor(h*3.)-1.; float spread=.10+.33*smoothstep(.12,.80,t);
p=vec2(.13*lane+u*.21-.12-.16*t, lane*spread+u*lane*.07);
r*=.72+1.67*(1.-u); heat+=.15*(1.-u);

}}
if(particle.emitter==4){low=vec3(0.035000,0.100000,0.490000);mid=vec3(0.055000,0.520000,1.000000);hot=vec3(0.620000,0.980000,1.000000);if(accent){

float lane=h<.53 ? 1. : -1.;
float span=.09+.14*sin(pi*t); float curl=sin(pi*(u*.91+t*.33));
p=vec2(-.42+.84*u,.06*sin(6.*u+2.*t)+lane*(span+.12*curl));
r*=.48+(lane>0. ? 1.30 : .91)*sin(pi*u); heat+=.16*curl;

}}
if(particle.emitter==5){low=vec3(0.035000,0.240000,0.120000);mid=vec3(0.260000,0.840000,0.075000);hot=vec3(0.860000,1.000000,0.400000);if(accent){

float child=h<.34 ? -1. : 1.; float fork=max(0.,u-.40);
p=vec2(.33-u*(child<0. ? .55 : .77),.20*u+child*fork*(.40+.39*t));
r*=.40+1.30*(1.-u); heat+=.15*(1.-u);

}}

if(accent){
    p+=vec2(j-.5,k-.5)*(.030+.028*t);
    p.y+=.08*t*t*(h-.5);
    float remain=1.-smoothstep(.12+.12*k,1.,t);
    r*=remain;
    heat=clamp(heat-.47*t*t,.05,.96);
}else{
    // The tail's forward end sits just inside the rear silhouette. Its
    // phase repeats while detached particles have a one-shot envelope.
    p.x=2.04-4.18*u;
    float taper=pow(1.-u,.85);
    p.y=(.022+.060*u)*sin(12.*u-phase)+.017*sin(22.*u+phase);
    float fluff=h>.91 ? .16*u : .018;
    p.y+=(j-.5)*(fluff+.026*taper);
    r*=taper*(.65+.75*k);
    heat=.29+.45*taper+.06*sin(12.*u-phase);
}
particle.velocity=(vec3(p,accent ? .10 : .02)-particle.position)*60.;
particle.radius=r;
particle.color=mix(mix(low,mid,smoothstep(.03,.63,heat)),hot,smoothstep(.62,.99,heat));
