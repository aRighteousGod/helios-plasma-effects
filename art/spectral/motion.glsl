
float pi=3.14159265;float tau=6.28318531;
float tick=floor(doc.time*60.0+0.5);
float phase=mod(tick-17.0+384.0,192.0)/192.0;
uint seed=uint(particle.id)*1664525u+1013904223u;
float h=float(seed & 65535u)/65536.0;
seed=seed*1664525u+1013904223u;float j=float(seed>>8u)/16777216.0;
seed=seed*1664525u+1013904223u;float k=float(seed>>8u)/16777216.0;
seed=seed*1664525u+1013904223u;float m=float(seed>>8u)/16777216.0;
seed=seed*1664525u+1013904223u;float l=float(seed>>8u)/16777216.0;
vec3 p=vec3(0.0);vec3 tint=vec3(1.0);float energy=0.5;float rad=0.01;
if (particle.emitter==0) {

float track = floor(h*2.0);
float a = tau*(j+phase*(track<0.5 ? 2.0 : -1.0));
float bend = 0.11*sin(3.0*a+tau*phase) + 0.045*sin(7.0*a+4.0*k);
float radius = 1.15+0.12*sin(2.0*a+track)+bend+(m-0.5)*0.13;
float roll = track<0.5 ? 0.61 : -0.76;
p=vec3(radius*cos(a),radius*sin(a)*0.48,radius*sin(a)*0.88);
p.xy=vec2(p.x*cos(roll)-p.y*sin(roll),p.x*sin(roll)+p.y*cos(roll));
float ridge=0.5+0.5*cos(2.0*a-tau*phase+track*2.3);
energy=0.28+0.66*pow(ridge,3.0)+0.09*k;
if(l>0.78){float u=fract(j+phase*2.0);float ar=a+0.75*u;
    p+=vec3(cos(ar),sin(ar),0.21)*(0.12+0.47*u)*sin(pi*u);
    energy=0.26+0.61*sin(pi*u);}
rad=(0.009+0.022*pow(k,4.0))*(0.65+0.45*energy);

tint=mix(vec3(0.035000,0.100000,0.490000),vec3(0.055000,0.520000,1.000000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(0.620000,0.980000,1.000000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==1) {

float sail=floor(h*5.0); float u=fract(j+phase*2.0);
float flag=sin(pi*u); float a=tau*(sail/5.0+phase)+0.68*u+0.17*sin(tau*u+sail);
float r=0.91+(0.50+0.18*sin(sail*1.9+tau*phase))*flag;
float width=(k-0.5)*(0.35*flag+0.025);
a+=width; r+=0.056*(m-0.5);
p=vec3(cos(a)*r,sin(a)*r*0.82,0.32*sin(a+0.9)+0.25*sin(pi*u));
energy=0.24+0.67*pow(1.0-abs(2.0*k-1.0),2.0)+0.12*m;
if(l>0.82){p.xy+=vec2(cos(a+0.95),sin(a+0.95))*0.42*u*u; energy=0.66+0.26*k;}
rad=(0.010+0.021*pow(m,5.0))*(0.50+0.60*flag);

tint=mix(vec3(0.035000,0.240000,0.120000),vec3(0.260000,0.840000,0.075000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(0.860000,1.000000,0.400000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==2) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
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

tint=mix(vec3(0.470000,0.055000,0.300000),vec3(1.000000,0.360000,0.090000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.880000,0.510000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==3) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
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

tint=mix(vec3(0.230000,0.070000,0.390000),vec3(0.960000,0.170000,0.600000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.760000,0.890000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==4) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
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

tint=mix(vec3(0.480000,0.110000,0.040000),vec3(1.000000,0.480000,0.045000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.930000,0.540000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==5) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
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

tint=mix(vec3(0.300000,0.075000,0.310000),vec3(0.980000,0.240000,0.300000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(1.000000,0.820000,0.580000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==6) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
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

tint=mix(vec3(0.035000,0.100000,0.490000),vec3(0.055000,0.520000,1.000000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(0.620000,0.980000,1.000000),smoothstep(0.55,1.0,energy));
}
if (particle.emitter==7) {

float lag=(l>0.72 ? 0.10 : 0.0)+0.060*j;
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

tint=mix(vec3(0.035000,0.240000,0.120000),vec3(0.260000,0.840000,0.075000),smoothstep(0.0,0.65,energy));
tint=mix(tint,vec3(0.860000,1.000000,0.400000),smoothstep(0.55,1.0,energy));
}
particle.velocity=(p-particle.position)*60.0;
particle.radius=rad;
particle.color=tint;
