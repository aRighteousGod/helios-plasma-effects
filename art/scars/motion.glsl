
float pi=3.14159265;float tau=6.28318531;
float tick=floor(doc.time*60.0+0.5);

uint seed=uint(particle.id); uint word=0u;
seed=seed*747796405u+2891336453u; word=((seed>>((seed>>28u)+4u))^seed)*277803737u; float h=float(((word>>22u)^word)>>8u)/16777216.0;
seed=seed*747796405u+2891336453u; word=((seed>>((seed>>28u)+4u))^seed)*277803737u; float j=float(((word>>22u)^word)>>8u)/16777216.0;
seed=seed*747796405u+2891336453u; word=((seed>>((seed>>28u)+4u))^seed)*277803737u; float k=float(((word>>22u)^word)>>8u)/16777216.0;
seed=seed*747796405u+2891336453u; word=((seed>>((seed>>28u)+4u))^seed)*277803737u; float m=float(((word>>22u)^word)>>8u)/16777216.0;
seed=seed*747796405u+2891336453u; word=((seed>>((seed>>28u)+4u))^seed)*277803737u; float l=float(((word>>22u)^word)>>8u)/16777216.0;

float sourceTick=57.0+floor(45.0*h);if(particle.emitter==2 || particle.emitter==3 || particle.emitter==5){sourceTick=37.0+floor(33.0*h);}if(l>.80){sourceTick+=floor(30.0+16.0*k);}
float phase=(sourceTick+min(tick-3.0,0.0))/191.0;
vec3 p=vec3(0.0);vec3 tint=vec3(1.0);float energy=0.5;float rad=0.01;
if (particle.emitter==0) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
if(l>.80){lag=.068+.092*h;}
float age=clamp((phase-lag)/max(0.01,1.0-lag),0.0,1.0);
float travel=1.0-pow(1.0-age,3.2);
float env=smoothstep(0.0,0.040,age)*(1.0-smoothstep(0.34+0.23*m,0.98+0.018*k,age));
energy=0.37+0.61*pow(k,2.2);

float arch=floor(h*7.0); float heading=tau*arch/7.0+0.19*sin(arch*7.2);
float along=clamp(0.10+age*(0.82+0.48*j+0.22*m)+0.24*j,0.0,1.05);
float foot=0.31+1.36*along;
float lift=(0.65+0.50*m)*sin(pi*along);
float sideways=0.35*sin(pi*along)+0.12*(k-0.5);
p=vec3(cos(heading)*foot-sin(heading)*sideways,
       sin(heading)*foot*0.66+cos(heading)*sideways+lift-0.68*age*age,
       sin(heading)*foot*0.35+lift*0.35);
if(l>0.72){p.xy+=vec2(0.23*sin(heading),-0.85)*age*age;energy*=0.82;}

// Dense short-range incandescent kernel; the eclipse keeps its center open.
if(l<0.15){
 float a=tau*j;float s=sqrt(k)*(0.06+0.59*travel)*(0.68+0.32*sin(a*5.0+age*7.0));
 p=vec3(cos(a)*s,sin(a)*s*.85,0.22*m);energy=0.60+0.4*m;
 env*=1.0-smoothstep(.07,.43,age);
}
rad=(0.010+0.031*pow(m,4.0))*env;
energy*=0.55+0.45*(1.0-age);

float scatter=fract(j*351.25+m*31.15);
p.xy*=5.65;
p.z*=1.7;
if(l>.80){
 float heading=tau*j+.10*sin(tau*j*7.0+2.*age)+.15*(m-.5)*age;
 float wave=1.-pow(1.-age,3.6+1.6*k);
 float plume=.5+.5*cos(7.0*heading-1.4*age+1.1*sin(3.*heading)+2.4*m);
 float rim=m>.69 ? .92+.08*k : .22+.74*sqrt(k);
 float reach=13.46*wave*rim;
 p=vec3(cos(heading)*reach,sin(heading)*reach,.08+.30*m);
 rad=(.008+.033*pow(scatter,3.5))*env*(.35+1.02*plume);
 energy=.25+.44*plume+.27*pow(scatter,3.);
}else{
 if(l<.15){
  float a=tau*j;
  float r=sqrt(k)*(.18+3.15*travel)*(.72+.20*sin(3.*a+3.*age)+.08*cos(7.*a-5.*age));
  p.xy=vec2(cos(a),sin(a)*.89)*r;
 }
 float extent=length(p.xy);
 vec2 orient=p.xy/max(.03,extent);
 vec2 side=vec2(-orient.y,orient.x);
 float filament=sin(2.6*p.x+1.4*sin(1.3*p.y)-4.*age);
 float grain=.12+.62*smoothstep(.1,.65,age);
 p.xy+=side*grain*(.6*filament+.7*(k-.5))+orient*grain*(m-.5);
 if(l>.52){p.xy+=orient*(.25+2.25*k)*sin(pi*age)+side*(scatter-.5)*(1.6*age);rad*=.72;}
 energy*=.79+.20*filament+.17*scatter;
 float dist=length(p.xy);
 if(dist>10.7){p.xy*= (10.7+2.68*(1.-exp(-(dist-10.7)/2.68)))/dist;}
 p.xy+=vec2(cos(j*tau),sin(j*tau))*(scatter-.5)*(.12+.58*age);
 rad*=1.04;
}

tint=mix(vec3(0.470000,0.055000,0.300000),vec3(1.000000,0.360000,0.090000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.880000,0.510000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==1) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
if(l>.80){lag=.068+.092*h;}
float age=clamp((phase-lag)/max(0.01,1.0-lag),0.0,1.0);
float travel=1.0-pow(1.0-age,3.2);
float env=smoothstep(0.0,0.040,age)*(1.0-smoothstep(0.34+0.23*m,0.98+0.018*k,age));
energy=0.37+0.61*pow(k,2.2);

float shell=floor(h*3.0); float a=mix(-2.19,1.71,j)+0.31*shell+0.72*age;
float r=0.17+1.58*travel+0.13*shell+(k-0.5)*0.13;
if(l>0.74){a+=0.82*age*age; r+=0.32*age*(0.3+m);}
p=vec3(cos(a)*r-0.24*travel,sin(a)*r*0.94,0.27*sin(a));
energy*=0.55+0.45*pow(0.5+0.5*cos(3.0*a+4.1*shell),2.0);
if(l>0.60){rad*=0.85;}

// Dense short-range incandescent kernel; the eclipse keeps its center open.
if(l<0.025){
 float a=tau*j;float s=sqrt(k)*(0.06+0.59*travel)*(0.68+0.32*sin(a*5.0+age*7.0));
 p=vec3(cos(a)*s,sin(a)*s*.85,0.22*m);energy=0.60+0.4*m;
 env*=1.0-smoothstep(.07,.43,age);
}
rad=(0.010+0.031*pow(m,4.0))*env;
energy*=0.55+0.45*(1.0-age);

float scatter=fract(j*351.25+m*31.15);
p.xy*=5.65;
p.z*=1.7;
if(l>.80){
 float heading=tau*j+.10*sin(tau*j*3.0+2.*age)+.15*(m-.5)*age;
 float wave=1.-pow(1.-age,3.6+1.6*k);
 float plume=.5+.5*cos(3.0*heading-1.4*age+1.1*sin(3.*heading)+2.4*m);
 float rim=m>.69 ? .92+.08*k : .22+.74*sqrt(k);
 float reach=13.46*wave*rim;
 p=vec3(cos(heading)*reach,sin(heading)*reach,.08+.30*m);
 rad=(.008+.033*pow(scatter,3.5))*env*(.35+1.02*plume);
 energy=.25+.44*plume+.27*pow(scatter,3.);
}else{
 if(l<.025){
  float a=tau*j;
  float r=sqrt(k)*(.18+3.15*travel)*(.72+.20*sin(3.*a+3.*age)+.08*cos(7.*a-5.*age));
  p.xy=vec2(cos(a),sin(a)*.89)*r;
 }
 float extent=length(p.xy);
 vec2 orient=p.xy/max(.03,extent);
 vec2 side=vec2(-orient.y,orient.x);
 float filament=sin(2.6*p.x+1.4*sin(1.3*p.y)-4.*age);
 float grain=.12+.62*smoothstep(.1,.65,age);
 p.xy+=side*grain*(.6*filament+.7*(k-.5))+orient*grain*(m-.5);
 if(l>.52){p.xy+=orient*(.25+2.25*k)*sin(pi*age)+side*(scatter-.5)*(1.6*age);rad*=.72;}
 energy*=.79+.20*filament+.17*scatter;
 float dist=length(p.xy);
 if(dist>10.7){p.xy*= (10.7+2.68*(1.-exp(-(dist-10.7)/2.68)))/dist;}
 p.xy+=vec2(cos(j*tau),sin(j*tau))*(scatter-.5)*(.12+.58*age);
 rad*=1.04;
}

tint=mix(vec3(0.230000,0.070000,0.390000),vec3(0.960000,0.170000,0.600000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.760000,0.890000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==2) {
phase+=.49*sin(pi*phase)*pow(1.-phase,1.5);

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
if(l>.80){lag=.068+.092*h;}
float age=clamp((phase-lag)/max(0.01,1.0-lag),0.0,1.0);
float travel=1.0-pow(1.0-age,3.2);
float env=smoothstep(0.0,0.040,age)*(1.0-smoothstep(0.34+0.23*m,0.98+0.018*k,age));
energy=0.37+0.61*pow(k,2.2);

float arm=floor(h*6.0);float d=clamp(age*(0.55+0.78*j),0.0,1.08);
float a=tau*arm/6.0+0.28*sin(5.1*arm)+2.35*d+(k-0.5)*(0.07+0.22*d);
float r=0.08+1.97*pow(d,0.77)+0.11*m*d;
if(l>0.77){float peel=smoothstep(.21+.20*m,.83,d);a+=0.62*peel;r+=0.24*peel;}
p=vec3(cos(a)*r,sin(a)*r*.81,0.5*sin(a)*r);
energy*=0.61+0.39*smoothstep(0.38,0.92,j);

// Dense short-range incandescent kernel; the eclipse keeps its center open.
if(l<0.15){
 float a=tau*j;float s=sqrt(k)*(0.06+0.59*travel)*(0.68+0.32*sin(a*5.0+age*7.0));
 p=vec3(cos(a)*s,sin(a)*s*.85,0.22*m);energy=0.60+0.4*m;
 env*=1.0-smoothstep(.07,.43,age);
}
rad=(0.010+0.031*pow(m,4.0))*env;
energy*=0.55+0.45*(1.0-age);

float scatter=fract(j*351.25+m*31.15);
p.xy*=5.65;
p.z*=1.7;
if(l>.80){
 float heading=tau*j+.10*sin(tau*j*6.0+2.*age)+.15*(m-.5)*age;
 float wave=1.-pow(1.-age,3.6+1.6*k);
 float plume=.5+.5*cos(6.0*heading-1.4*age+1.1*sin(3.*heading)+2.4*m);
 float rim=m>.69 ? .92+.08*k : .22+.74*sqrt(k);
 float reach=13.46*wave*rim;
 p=vec3(cos(heading)*reach,sin(heading)*reach,.08+.30*m);
 rad=(.008+.033*pow(scatter,3.5))*env*(.35+1.02*plume);
 energy=.25+.44*plume+.27*pow(scatter,3.);
}else{
 if(l<.15){
  float a=tau*j;
  float r=sqrt(k)*(.18+3.15*travel)*(.72+.20*sin(3.*a+3.*age)+.08*cos(7.*a-5.*age));
  p.xy=vec2(cos(a),sin(a)*.89)*r;
 }
 float extent=length(p.xy);
 vec2 orient=p.xy/max(.03,extent);
 vec2 side=vec2(-orient.y,orient.x);
 float filament=sin(2.6*p.x+1.4*sin(1.3*p.y)-4.*age);
 float grain=.12+.62*smoothstep(.1,.65,age);
 p.xy+=side*grain*(.6*filament+.7*(k-.5))+orient*grain*(m-.5);
 if(l>.52){p.xy+=orient*(.25+2.25*k)*sin(pi*age)+side*(scatter-.5)*(1.6*age);rad*=.72;}
 energy*=.79+.20*filament+.17*scatter;
 float dist=length(p.xy);
 if(dist>10.7){p.xy*= (10.7+2.68*(1.-exp(-(dist-10.7)/2.68)))/dist;}
 p.xy+=vec2(cos(j*tau),sin(j*tau))*(scatter-.5)*(.12+.58*age);
 rad*=1.04;
}

tint=mix(vec3(0.480000,0.110000,0.040000),vec3(1.000000,0.480000,0.045000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.930000,0.540000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==3) {
phase+=.49*sin(pi*phase)*pow(1.-phase,1.5);

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
if(l>.80){lag=.068+.092*h;}
float age=clamp((phase-lag)/max(0.01,1.0-lag),0.0,1.0);
float travel=1.0-pow(1.0-age,3.2);
float env=smoothstep(0.0,0.040,age)*(1.0-smoothstep(0.34+0.23*m,0.98+0.018*k,age));
energy=0.37+0.61*pow(k,2.2);

float arm=floor(h*3.0);float heading=tau*arm/3.0+0.31+0.18*sin(arm*3.9);
float d=age*(0.46+0.72*j);float s=(k-0.5)*0.10;
float fork=smoothstep(0.19,0.76,d)*(m<0.46 ? -0.56 : 0.42);
float a=heading+s+fork+0.12*sin(d*10.0+arm);
float r=0.07+1.83*pow(clamp(d,0.0,1.13),0.86);
if(l>0.69){a+=0.54*(k-.5)*d;r+=0.17*sin(pi*j)*d;}
p=vec3(r*cos(a),r*sin(a)*.90,0.32*r*sin(2.*a));

// Dense short-range incandescent kernel; the eclipse keeps its center open.
if(l<0.15){
 float a=tau*j;float s=sqrt(k)*(0.06+0.59*travel)*(0.68+0.32*sin(a*5.0+age*7.0));
 p=vec3(cos(a)*s,sin(a)*s*.85,0.22*m);energy=0.60+0.4*m;
 env*=1.0-smoothstep(.07,.43,age);
}
rad=(0.010+0.031*pow(m,4.0))*env;
energy*=0.55+0.45*(1.0-age);

float scatter=fract(j*351.25+m*31.15);
p.xy*=5.65;
p.z*=1.7;
if(l>.80){
 float heading=tau*j+.10*sin(tau*j*3.0+2.*age)+.15*(m-.5)*age;
 float wave=1.-pow(1.-age,3.6+1.6*k);
 float plume=.5+.5*cos(3.0*heading-1.4*age+1.1*sin(3.*heading)+2.4*m);
 float rim=m>.69 ? .92+.08*k : .22+.74*sqrt(k);
 float reach=13.46*wave*rim;
 p=vec3(cos(heading)*reach,sin(heading)*reach,.08+.30*m);
 rad=(.008+.033*pow(scatter,3.5))*env*(.35+1.02*plume);
 energy=.25+.44*plume+.27*pow(scatter,3.);
}else{
 if(l<.15){
  float a=tau*j;
  float r=sqrt(k)*(.18+3.15*travel)*(.72+.20*sin(3.*a+3.*age)+.08*cos(7.*a-5.*age));
  p.xy=vec2(cos(a),sin(a)*.89)*r;
 }
 float extent=length(p.xy);
 vec2 orient=p.xy/max(.03,extent);
 vec2 side=vec2(-orient.y,orient.x);
 float filament=sin(2.6*p.x+1.4*sin(1.3*p.y)-4.*age);
 float grain=.12+.62*smoothstep(.1,.65,age);
 p.xy+=side*grain*(.6*filament+.7*(k-.5))+orient*grain*(m-.5);
 if(l>.52){p.xy+=orient*(.25+2.25*k)*sin(pi*age)+side*(scatter-.5)*(1.6*age);rad*=.72;}
 energy*=.79+.20*filament+.17*scatter;
 float dist=length(p.xy);
 if(dist>10.7){p.xy*= (10.7+2.68*(1.-exp(-(dist-10.7)/2.68)))/dist;}
 p.xy+=vec2(cos(j*tau),sin(j*tau))*(scatter-.5)*(.12+.58*age);
 rad*=1.04;
}

tint=mix(vec3(0.300000,0.075000,0.310000),vec3(0.980000,0.240000,0.300000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.820000,0.580000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==4) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
if(l>.80){lag=.068+.092*h;}
float age=clamp((phase-lag)/max(0.01,1.0-lag),0.0,1.0);
float travel=1.0-pow(1.0-age,3.2);
float env=smoothstep(0.0,0.040,age)*(1.0-smoothstep(0.34+0.23*m,0.98+0.018*k,age));
energy=0.37+0.61*pow(k,2.2);

float a=tau*j;float z=2.0*k-1.0;
// Stable apertures gather particles along the shell lip as the sharp crest passes.
float hole=atan(sin(a-1.2),cos(a-1.2));
if(abs(hole)<.27 && z>-.4 && z<.5){a+=sign(hole)*(.27-abs(hole));}
float ring=sqrt(max(0.0,1.0-z*z));
float crest=0.16*pow(0.5+0.5*cos(5.0*a+4.4*z-5.1*age),8.0)+0.051*sin(9.0*z+2.7*a);
float r=0.10+(1.49+0.10*m+crest)*travel;
if(h<0.64){z=mix(z,0.34*sin(2.0*a+3.0*age),0.81);ring=sqrt(max(0.0,1.-z*z));}
if(h>0.77){r+=0.26*age;p.y-=0.65*age*age;}
p+=vec3(r*ring*cos(a),r*(0.75*z+0.65*ring*sin(a)),r*(0.65*z-0.75*ring*sin(a)));
energy*=0.39+0.61*pow(0.5+0.5*cos(3.0*a+3.6*z-4.1*age),1.5);

// Dense short-range incandescent kernel; the eclipse keeps its center open.
if(l<0.15){
 float a=tau*j;float s=sqrt(k)*(0.06+0.59*travel)*(0.68+0.32*sin(a*5.0+age*7.0));
 p=vec3(cos(a)*s,sin(a)*s*.85,0.22*m);energy=0.60+0.4*m;
 env*=1.0-smoothstep(.07,.43,age);
}
rad=(0.010+0.031*pow(m,4.0))*env;
energy*=0.55+0.45*(1.0-age);

float scatter=fract(j*351.25+m*31.15);
p.xy*=5.65;
p.z*=1.7;
if(l>.80){
 float heading=tau*j+.10*sin(tau*j*5.0+2.*age)+.15*(m-.5)*age;
 float wave=1.-pow(1.-age,3.6+1.6*k);
 float plume=.5+.5*cos(5.0*heading-1.4*age+1.1*sin(3.*heading)+2.4*m);
 float rim=m>.69 ? .92+.08*k : .22+.74*sqrt(k);
 float reach=13.46*wave*rim;
 p=vec3(cos(heading)*reach,sin(heading)*reach,.08+.30*m);
 rad=(.008+.033*pow(scatter,3.5))*env*(.35+1.02*plume);
 energy=.25+.44*plume+.27*pow(scatter,3.);
}else{
 if(l<.15){
  float a=tau*j;
  float r=sqrt(k)*(.18+3.15*travel)*(.72+.20*sin(3.*a+3.*age)+.08*cos(7.*a-5.*age));
  p.xy=vec2(cos(a),sin(a)*.89)*r;
 }
 float extent=length(p.xy);
 vec2 orient=p.xy/max(.03,extent);
 vec2 side=vec2(-orient.y,orient.x);
 float filament=sin(2.6*p.x+1.4*sin(1.3*p.y)-4.*age);
 float grain=.12+.62*smoothstep(.1,.65,age);
 p.xy+=side*grain*(.6*filament+.7*(k-.5))+orient*grain*(m-.5);
 if(l>.52){p.xy+=orient*(.25+2.25*k)*sin(pi*age)+side*(scatter-.5)*(1.6*age);rad*=.72;}
 energy*=.79+.20*filament+.17*scatter;
 float dist=length(p.xy);
 if(dist>10.7){p.xy*= (10.7+2.68*(1.-exp(-(dist-10.7)/2.68)))/dist;}
 p.xy+=vec2(cos(j*tau),sin(j*tau))*(scatter-.5)*(.12+.58*age);
 rad*=1.04;
}

tint=mix(vec3(0.035000,0.100000,0.490000),vec3(0.055000,0.520000,1.000000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(0.620000,0.980000,1.000000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==5) {
phase+=.49*sin(pi*phase)*pow(1.-phase,1.5);

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
if(l>.80){lag=.068+.092*h;}
float age=clamp((phase-lag)/max(0.01,1.0-lag),0.0,1.0);
float travel=1.0-pow(1.0-age,3.2);
float env=smoothstep(0.0,0.040,age)*(1.0-smoothstep(0.34+0.23*m,0.98+0.018*k,age));
energy=0.37+0.61*pow(k,2.2);

float petal=floor(h*7.0);float d=age*(0.48+0.75*j);
float a=tau*petal/7.0+0.17*sin(3.7*petal)+0.99*d;
float w=(2.*k-1.)*(0.06+0.32*sin(pi*clamp(d,0.,1.)));
a+=w+0.19*sin(5.5*d+petal);float r=0.08+1.78*pow(clamp(d,0.,1.16),0.77);
if(l>.81){r+=.20*d;a+=.35*d*d;}
p=vec3(r*cos(a),r*sin(a)*.91,0.35*r*sin(a+petal));
energy*=0.48+0.52*pow(1.-abs(2.*k-1.),2.);

// Dense short-range incandescent kernel; the eclipse keeps its center open.
if(l<0.15){
 float a=tau*j;float s=sqrt(k)*(0.06+0.59*travel)*(0.68+0.32*sin(a*5.0+age*7.0));
 p=vec3(cos(a)*s,sin(a)*s*.85,0.22*m);energy=0.60+0.4*m;
 env*=1.0-smoothstep(.07,.43,age);
}
rad=(0.010+0.031*pow(m,4.0))*env;
energy*=0.55+0.45*(1.0-age);

float scatter=fract(j*351.25+m*31.15);
p.xy*=5.65;
p.z*=1.7;
if(l>.80){
 float heading=tau*j+.10*sin(tau*j*7.0+2.*age)+.15*(m-.5)*age;
 float wave=1.-pow(1.-age,3.6+1.6*k);
 float plume=.5+.5*cos(7.0*heading-1.4*age+1.1*sin(3.*heading)+2.4*m);
 float rim=m>.69 ? .92+.08*k : .22+.74*sqrt(k);
 float reach=13.46*wave*rim;
 p=vec3(cos(heading)*reach,sin(heading)*reach,.08+.30*m);
 rad=(.008+.033*pow(scatter,3.5))*env*(.35+1.02*plume);
 energy=.25+.44*plume+.27*pow(scatter,3.);
}else{
 if(l<.15){
  float a=tau*j;
  float r=sqrt(k)*(.18+3.15*travel)*(.72+.20*sin(3.*a+3.*age)+.08*cos(7.*a-5.*age));
  p.xy=vec2(cos(a),sin(a)*.89)*r;
 }
 float extent=length(p.xy);
 vec2 orient=p.xy/max(.03,extent);
 vec2 side=vec2(-orient.y,orient.x);
 float filament=sin(2.6*p.x+1.4*sin(1.3*p.y)-4.*age);
 float grain=.12+.62*smoothstep(.1,.65,age);
 p.xy+=side*grain*(.6*filament+.7*(k-.5))+orient*grain*(m-.5);
 if(l>.52){p.xy+=orient*(.25+2.25*k)*sin(pi*age)+side*(scatter-.5)*(1.6*age);rad*=.72;}
 energy*=.79+.20*filament+.17*scatter;
 float dist=length(p.xy);
 if(dist>10.7){p.xy*= (10.7+2.68*(1.-exp(-(dist-10.7)/2.68)))/dist;}
 p.xy+=vec2(cos(j*tau),sin(j*tau))*(scatter-.5)*(.12+.58*age);
 rad*=1.04;
}

tint=mix(vec3(0.035000,0.240000,0.120000),vec3(0.260000,0.840000,0.075000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(0.860000,1.000000,0.400000),smoothstep(0.55,1.0,energy));
}

if(tick<=3.0){
 p.z+=4.8;
 particle.velocity=(p-particle.position)*60.0;
 particle.radius=max(.006,rad);
 particle.color=tint;
}else{
 vec3 pos=particle.position;
 vec3 v=particle.velocity;
 float step=tick-3.0;
 vec2 outDir=pos.xy/max(.12,length(pos.xy));
 vec2 tangent=vec2(-outDir.y,outDir.x);
 bool ground=pos.z < particle.radius+.065;
 if(step<1.5){v.xy*=.22;v.z=clamp(v.z,-7.0,4.0);}
 v.z-=.86;
 v.xy*=ground?.87:.975;
 float grain=.25+.75*k;
 float rem=clamp((76.-step)/52.,0.,1.);
 if(ground){
    if(particle.emitter==0){if(m<.49){v.xy*=.40;}else{v.xy+=vec2(.035,-.63)*grain*rem;}}
if(particle.emitter==1){if(k<.36){v.xy*=.44;}else{v.xy+=tangent*(.43+.24*h)*rem;}}
if(particle.emitter==2){if(m<.39){v.xy*=.37;}else{v.xy+=(tangent*.89+outDir*.10)*grain*rem;}}
if(particle.emitter==3){if(k<.41){v.xy*=.42;}else{v.xy+=(outDir*.47+tangent*(k-.5)*.52)*rem;}}
if(particle.emitter==4){if(step>43.&&h<.53){v.xy*=.21;}else{v.xy+=(step<43.?outDir*.55:-outDir*.72)*grain*rem;}}
if(particle.emitter==5){if(length(pos.xy)>6.2&&k<.51){v.xy*=.36;}else{v.xy+=(outDir*.41+tangent*.28)*grain*rem;}}
    if(length(pos.xy)>12.95){v.xy-=outDir*max(0.,dot(v.xy,outDir))*.96;}
 }
 if(step>=77.){v.xy=vec2(0.);}
 particle.velocity=v;
}
