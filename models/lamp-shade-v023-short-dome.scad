// Lamp Shade V0.23 -- candidate shorter dome, not installation qualified.
// Separate source candidate; exact equivalence to printed K5 V3 mesh not established.
// V0.22 mounting ring preserved; dome shortened 3/16 inch and nominal dome wall 1.5 mm.
// Z=0 at ceiling-facing upper lip; dome points upward in print coordinates.
mode="full"; // [full:ring]
od=228; height=75-4.7625; t=2; dome_t=1.5; dome_transition=5; wall_inset=12; overhang=2.5; clear_h=11;
slot_outer=34; slot_inner=19; slot_back=21; corner_r=0.5;
ramp_arc=81; // A-to-B circumferential length at nominal outside wall
ramp_left_h=4; ramp_depth=3; ramp_entry=6;
recess_h=4; recess_depth=1.5; lock_count=3; lock_phase=0;
N=720;
R=od/2; rw=R-wall_inset; ri=rw-t; H=clear_h+2*t;
slot_shift=slot_back-wall_inset-t;
function clamp(x,a,b)=min(max(x,a),b);
function smooth(x)=let(u=clamp(x,0,1)) u*u*(3-2*u);
function ang(ch,r)=2*asin(ch/(2*r));
si=ang(slot_inner,rw)/2; so=ang(slot_outer,rw)/2;
ra=ramp_arc/rw*180/PI; ea=ang(ramp_entry,rw);
function local(a)=((a-lock_phase+180/lock_count)% (360/lock_count)+360/lock_count)%(360/lock_count)-180/lock_count;
function u(a)=-local(a);
function rounded_linear(x,w,b)= x<=0?0:x>=w?1:b<=0?x/w:x<b?x*x/(2*b*(w-b)):x>w-b?1-(w-x)*(w-x)/(2*b*(w-b)):(x-b/2)/(w-b);
function slot(a)=slot_shift*rounded_linear(so-abs(u(a)),so-si,min((so-si)/3,corner_r/rw*180/PI));
// V0.19: shorten A-to-B by 8 mm; keep B fixed.
function ramp_fraction(a)=clamp((u(a)-ramp_start)/ra,0,1);
function ramp_h(a)=ramp_left_h+(clear_h-ramp_left_h)*ramp_fraction(a);
// Rising portion ends at the left inner tab edge; continue beneath tab.
// Follow the same rounded RHS return as the upper lip.
// Keep the 3 mm plateau. On the RHS, hold depth until the tab's
// return reaches that depth, then follow its actual radial path.
function ramp_rad(a)=ramp_depth*clamp((u(a)-ramp_start)/ea,0,1)*
    (u(a)<=si?1:min(ramp_depth,slot(a))/ramp_depth);
// V0.11 diagnostic: only the accepted V0.8 ramp defines the wall.
// Keep slot() solely as the reference for the unchanged RHS return.
// No independent tab notch, rectangular recess, or lip junction blend.
// Diagnostic circular upper lip: both top edges are independent of ramp.
// Existing section topology connects the inner top edge to the wall at z=t
// with a bevel where necessary; the outer underside spans to the wall.
function ramp_wall_shift(a,z)=ramp_rad(a)*(ramp_h(a)>=clear_h?1:smooth((z-(t+clear_h-ramp_h(a))+0.15)/0.45));
// V0.15: a single local recess relative to the accepted V0.14 wall.
// Start directly at the underside of the upper lip; no upper-edge gate.
// Keep the lip outline and the underlying ramp functions unchanged.
// Match the actual flat portion of the clipped upper tab, not nominal si.
// Invert the same rounded slot function by bisection; preserve the tab and ramp.
function tab_half_angle(lo=0,hi=so,n=32)=n==0?(lo+hi)/2:
    let(m=(lo+hi)/2, d=slot_shift*rounded_linear(so-m,so-si,min((so-si)/3,corner_r/rw*180/PI)))
    d>ramp_depth ? tab_half_angle(m,hi,n-1) : tab_half_angle(lo,m,n-1);
recess_half_angle=tab_half_angle();
ramp_end=-recess_half_angle;
ramp_start=ramp_end-ra;
recess_enabled=true;
recess_edge=0.5;
recess_left_entry=8; // shared circumferential transition on both sides
// V0.21: move only the recess LHS by 4 mm at the nominal wall radius.
// Keep the original angular anchor for the ramp and tab unchanged.
recess_extend_left=4;
function recess_profile(a,z,extra)=recess_enabled && z>=t && z<t+recess_h ?
    recess_depth*smooth((u(a)+recess_half_angle+extra/rw*180/PI)/(recess_left_entry/rw*180/PI))*
    smooth((recess_half_angle-u(a))/(recess_left_entry/rw*180/PI))*
    smooth((t+recess_h-z)/recess_edge) : 0;
function recess_offset(a,z)=recess_profile(a,z,recess_extend_left);
// Freeze the V0.20 lip curve, which formerly inherited recess displacement.
function lip_reference_shift(a)=ramp_wall_shift(a,t)+recess_profile(a,t,0);
function shift(a,z)=ramp_wall_shift(a,z)+recess_offset(a,z);
// V0.22: back the sloping ramp shoulder from the outside only.
// Keep the entire inner contact profile, lip, recess function and ramp
// anchors unchanged. Delay the outer shoulder axially by up to 1.2 mm.
// Fade out over the last 4 mm of ramp and at the upper lip junction.
ramp_backing=1.2;
ramp_backing_end_fade=4;
function ramp_backing_delta(a,z)=
    let(d=ramp_backing*smooth((ramp_end-u(a))/(ramp_backing_end_fade/rw*180/PI)))
    u(a)>ramp_start && u(a)<ramp_end ?
        max(0,ramp_wall_shift(a,z)-ramp_wall_shift(a,z-d))*
        smooth((z-t)/0.5)*smooth((t+clear_h-z)/0.5) : 0;
function outer_wall_radius(a,z)=rw-shift(a,z)+ramp_backing_delta(a,z);
// V0.13: lip-only tab. Use the accepted ramp's RHS return exactly.
// Limit the tab displacement to the ramp depth to avoid a reversed
// underside or an oversized bevel where the lip joins the wall.
// Mirror the accepted RHS profile on the LHS; wall remains untouched.
function lip_tab_shift(a)=min(ramp_depth,slot(a));
function lip_inner(a)=ri-lip_tab_shift(a);
function lip_outer(a)=rw+overhang-lip_tab_shift(a);
// V0.19: round the inward top corner only, tangent to the existing
// inner wall bevel and upper lip face. Setback is along each adjacent
// edge, not a circular radius. Preserve every wall sample and outer edge.
lip_inner_round=1.5;
lip_round_steps=8;
function lip_inner_curve(a)=
    let(v=[lip_inner(a),0],
        w=[ri-lip_reference_shift(a),t],
        p0=v+(w-v)*min(lip_inner_round/norm(w-v),0.95),
        p1=v+[min(lip_inner_round,(lip_outer(a)-lip_inner(a))*0.95),0])
    [for(i=[0:lip_round_steps]) let(f=i/lip_round_steps)
        p0*(1-f)*(1-f)+v*2*f*(1-f)+p1*f*f];
zs=[for(j=[0:44]) t+clear_h*j/44];
function ring_section(a)=concat(
 [[lip_outer(a),0],[lip_outer(a),t]],
 [for(z=zs) [outer_wall_radius(a,z),z]],
 [[R-1,t+clear_h],[R,t+clear_h+0.6],[R,H-0.6],[R-1,H]],
 [[ri,H]],
 [for(j=[len(zs)-1:-1:0]) [ri-shift(a,zs[j]),zs[j]]],
 lip_inner_curve(a));
function xyz(p,a)=[p[0]*cos(a),p[0]*sin(a),p[1]];
function section(a)=mode=="ring"?ring_section(a):full_section(a);
profile=[[0,0],[25,1.8],[50,7.2],[75,18.2],[90,28.8],[100,37.8],[105,43.2],[110,49.4],[112,53],[113.4,56],[114,59.5]];
function sec(i)=(profile[i+1][1]-profile[i][1])/(profile[i+1][0]-profile[i][0]);
function tangent(i)=i==0?0:i==len(profile)-1?sec(i-1):2/(1/sec(i-1)+1/sec(i));
function drop(i,u)=let(dx=profile[i+1][0]-profile[i][0],y0=profile[i][1],y1=profile[i+1][1]) (2*u^3-3*u^2+1)*y0+(u^3-2*u^2+u)*dx*tangent(i)+(-2*u^3+3*u^2)*y1+(u^3-u^2)*dx*tangent(i+1);
P=concat([for(i=[0:len(profile)-2],j=[0:11]) let(u=j/12) [(profile[i][0]+u*(profile[i+1][0]-profile[i][0]))*R/114,height-drop(i,u)*(height-H)/59.5]],[[R,H]]);
function inner(i)=let(p=P[i],a=P[max(0,i-1)],b=P[min(len(P)-1,i+1)],dx=b[0]-a[0],dz=b[1]-a[1],l=sqrt(dx*dx+dz*dz),dt=t+(dome_t-t)*smooth((p[1]-H)/dome_transition)) [max(0,p[0]+dt*dz/l),p[1]-dt*dx/l];
function full_section(a)=let(q=ring_section(a)) concat(
 [for(i=[0:len(zs)+4]) q[i]],
 [for(i=[len(P)-1:-1:0]) P[i]],
 [for(i=[0:len(P)-2]) if(inner(i)[1]>H+0.1) inner(i)],
 [[R-t,H],[ri,H]],
 [for(j=[len(zs)-1:-1:0]) [ri-shift(a,zs[j]),zs[j]]],
 lip_inner_curve(a));
module model(){
 pts=[for(i=[0:N-1]) each [for(p=section(i*360/N)) xyz(p,i*360/N)]];
 faces=[for(i=[0:N-1],j=[0:M-1]) each let(a=i*M+j,b=i*M+(j+1)%M,c=((i+1)%N)*M+(j+1)%M,d=((i+1)%N)*M+j)
 concat(pts[a]==pts[b]||pts[b]==pts[c]||pts[c]==pts[a]?[]:[[a,b,c]],pts[a]==pts[c]||pts[c]==pts[d]||pts[d]==pts[a]?[]:[[a,c,d]])];
 polyhedron(points=pts,faces=faces,convexity=12);
}
M=len(section(0));
model();
