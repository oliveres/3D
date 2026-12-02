// RISER fibre breakout enclosure — fit prototype v17, units mm.
// Two open halves; rack ears are fused into the lower half before subtracting bores.
/* [Cable sizes] */
riser_width = 13.2; // [6:0.1:18]
riser_height = 13.7; // [6:0.1:18]
conduit_diameter = 15.8; // [10:0.1:16]
conduit_inner_diameter = 10.5; // [4:0.1:14]
/* [Rack mounting] */
rack_side = "left"; // [left:Left of the open base, right:Right of the open base]
/* [Export] */
part = "layout"; // [base:Lower half for printing, lid:Upper half for printing, layout:Both halves for printing, assembly:Assembled]
/* [Advanced fit] */
pilot_diameter = 2.4; // [2.2:0.1:2.6]
conduit_rib_interference = 0.7; // [0:0.05:1]
/* [Hidden] */
$fn=80;
// Add a straight 50 mm routing section before the original divider.
routing_extension=50;
W=46; L=72+routing_extension; floor=3; wall=2.6;
pilot_depth=12; tie_head_depth=5; tie_head_width=9; tie_head_length=8;
// Preserve the floor below the deepest tie-head pocket and the blind pilots.
// Round each half up to the next 0.5 mm; default: 16 mm per half, 32 mm assembled.
HH=ceil(2*max(pilot_depth+floor,max(riser_height,conduit_diameter)/2+tie_head_depth+floor))/2;
H=2*HH;
// Before the funnels, follow the top of the conduit bore. Taper to HH over the funnels.
fin_top=HH+conduit_inner_diameter/2; fin_height=fin_top-floor; fin_clearance=.3;
assert(fin_top<=H-floor-1,"The base divider needs at least 1 mm clearance below the lid floor.");
neck=14; tie_u=10; tie_width=4.2; tie_inner=1; tie_outer=2.3; tie_bottom_extra=.5;
riser_stop_length=2; riser_jacket=1.5; // Axial extension and nominal jacket thickness.
fin_end=L-neck; // Stop exactly at the conduit seating shoulder, before the tie channel.
centres=[W/2-(conduit_diameter+8)/2,W/2+(conduit_diameter+8)/2];
guide_length=10;
guide_exit=conduit_inner_diameter-.6; // 0.3 mm radial margin inside the measured conduit ID.
guide_mouth=conduit_inner_diameter+3.5;
screws=[[6.5,7],[W-6.5,7],[W/2,L-5]];
rack_pitch=44.45; // Middle holes of two adjacent rack units (EIA-310 / IEC 60297 pattern).
// Centre the original rack-hole pair on the extended enclosure.
rack_ys=[L/2-rack_pitch/2,L/2+rack_pitch/2];
ear_offset=18; ear_radius=9; ear_thickness=4; rack_hole=6.6; root_blend=3;
assert(riser_width>=6&&riser_width<=18&&riser_height>=6&&riser_height<=18);
assert(conduit_diameter>=10&&conduit_diameter<=16,"Two outlets plus the centre screw must fit the 46 mm body.");
assert(conduit_inner_diameter>=4&&conduit_inner_diameter<=14&&conduit_inner_diameter<=conduit_diameter-2,"Conduit inside diameter must be 4–14 mm and at least 2 mm smaller than its outside diameter.");
assert(pilot_diameter>=2.2&&pilot_diameter<=2.6);
assert(conduit_rib_interference>=0&&conduit_rib_interference<=1);
assert(rack_side=="left"||rack_side=="right");
module rr(w,l,r,h){linear_extrude(height=h)hull()for(x=[r,w-r])for(y=[r,l-r])translate([x,y])circle(r=r,$fn=24);}
module rr2(w,l,r){hull()for(x=[r,w-r])for(y=[r,l-r])translate([x,y])circle(r=r,$fn=40);}
module on_rack_side(){
 if(rack_side=="left")children();
 if(rack_side=="right")translate([W,0,0])mirror([1,0,0])children();
}
module rack_footprint(){
 // Closing the combined 2D outline blends the concave ear roots into the body.
 // One extrusion across the joint eliminates internal walls between ear and floor.
 offset(r=-root_blend,$fn=48)offset(r=root_blend,$fn=48)union(){
  rr2(W,L,3);
  for(y=rack_ys)hull(){
   translate([-ear_offset,y])circle(r=ear_radius,$fn=80);
   translate([-3,y-10])rr2(10,20,3);
  }
 }
}
module rack_positive(){on_rack_side(){
 linear_extrude(height=floor)rack_footprint();
 // The external ear is 4 mm thick; its rear face is coplanar with the box floor.
 intersection(){
  linear_extrude(height=ear_thickness)rack_footprint();
  translate([-40,-10,0])cube([40+wall,L+20,ear_thickness]);
 }
 for(y=rack_ys)intersection(){
  linear_extrude(height=HH)rack_footprint();
  // Broad external buttress and internal floor ramp; solid overlap with the shell.
  translate([0,y+10,0])rotate([90,0,0])linear_extrude(height=20)polygon(concat(
   [[-10,0],[8,0],[8,floor],[wall,6],[wall,12]],
   [for(i=[40:-1:0])let(t=i/40)[bezier(-10,-6.5,-4,0,t),bezier(ear_thickness,ear_thickness,11.5,12,t)]]));
 }
}}
module rack_holes(){on_rack_side()for(y=rack_ys)translate([-ear_offset,y,0]){
 translate([0,0,-.1])cylinder(d=rack_hole,h=ear_thickness+.2,$fn=80);
 translate([0,0,-.01])cylinder(d1=rack_hole+.6,d2=rack_hole,h=.31,$fn=80);
 translate([0,0,ear_thickness-.3])cylinder(d1=rack_hole,d2=rack_hole+.6,h=.31,$fn=80);
}}
// All internal ports open along the joint so cables need not be threaded through.
module at_port(x,out=false){translate([x,out?L:0,HH])rotate([out?90:-90,0,0])children();}
module port_bore(dx,dz,interference=0){
 r=dz/2;
 // Smooth retaining rib at u=5 and flared entry; the bore stays straight to the stop.
 prof=concat([[0,-.2],[r+.8,-.2],[r+.2,1.2],[r+.2,4.3]],
  [for(i=[0:10])let(u=4.3+1.4*i/10,drop=(.2+interference/2)*pow(sin(180*i/10),2))[r+.2-drop,u]],
  [[r+.2,14.2],[0,14.2]]);
 scale([dx/dz,1,1])rotate_extrude($fn=80)polygon(prof);
}
// Straight RISER bore through to a flat jacket stop; no widening before the stop.
// Each ellipse axis loses 2 x jacket thickness; both halves share the same passage.
module riser_bore(){
 intersection(){
  port_bore(riser_width,riser_height);
  translate([-riser_width,-riser_height,-.3])
   cube([2*riser_width,2*riser_height,neck+.3]);
 }
 translate([0,0,neck-.01])linear_extrude(height=riser_stop_length+.21)
  scale([(riser_width-2*riser_jacket)/2,(riser_height-2*riser_jacket)/2])circle(r=1,$fn=80);
}
// The conduit ends at u=14. A smaller smooth guide bore shields its cut edge.
// Quadratic flare: tangent to the straight bore at the stop, opening into the box.
module conduit_bore(){
 r=conduit_diameter/2; g=guide_exit/2; m=guide_mouth/2;
 prof=concat([[0,-.2],[r+.8,-.2],[r+.2,1.2],[r+.2,4.3]],
  [for(i=[0:10])let(u=4.3+1.4*i/10,drop=(.2+conduit_rib_interference/2)*pow(sin(180*i/10),2))[r+.2-drop,u]],
  [[r+.2,neck],[g,neck]],
  [for(i=[1:40])let(t=i/40)[g+(m-g)*t*t,neck+guide_length*t]],
  [[m+.085,neck+guide_length+.2],[0,neck+guide_length+.2]]);
 rotate_extrude($fn=96)polygon(prof);
}
function bezier(a,b,c,d,t)=(1-t)*(1-t)*(1-t)*a+3*(1-t)*(1-t)*t*b+3*(1-t)*t*t*c+t*t*t*d;
module guide_fin_outline(){
 // Rounded 1.2 mm nose starts at Y=83 mm, leaving 67 mm after the RISER stop extension.
 // Tangent-continuous sides join the unchanged outlet funnels.
 // Shared planform; the divider belongs to the base only.
 m=guide_mouth/2; g=guide_exit/2; half_pitch=(conduit_diameter+8)/2;
 h=half_pitch-m; slope=2*(m-g)/guide_length;
 right=concat([for(i=[0:48])let(t=i/48)
  [W/2+bezier(1.2,1.2,h-slope*8,h,t),routing_extension+bezier(34.2,40,40,48,t)]],
  [for(i=[1:32])let(t=i/32)[W/2+half_pitch-(g+(m-g)*(1-t)*(1-t)),fin_end-guide_length+guide_length*t]]);
 outline=concat(right,[for(i=[len(right)-1:-1:0])[W-right[i][0],right[i][1]]],
  [for(i=[1:23])let(a=180+180*i/24)[W/2+1.2*cos(a),routing_extension+34.2+1.2*sin(a)]]);
 polygon(outline);
}
module guide_fin(){
 // Preserve the planform and front height. Slope down over the full guide length,
 // from the funnel mouths to the conduit stop, ending flush with the joint plane.
 intersection(){
  linear_extrude(height=fin_top)guide_fin_outline();
  translate([-1,0,0])rotate([90,0,90])linear_extrude(height=W+2)
   polygon([[0,0],[L,0],[L,HH],[fin_end,HH],
            [fin_end-guide_length,fin_top],[0,fin_top]]);
 }
}
module lid_fin_clearance(){
 // Open recess, leaving the 3 mm lid floor intact; no opposing divider face.
 translate([0,0,floor])linear_extrude(height=HH-floor+.1)
  offset(r=fin_clearance,$fn=32)guide_fin_outline();
}
module tie_underpass(dx,dz){
 // U passage below the cradle, with both ends open at the joint.
 // Keep the cradle roof and 4.2 mm bridge span; deepen the bottom by 0.5 mm.
 // Stretch only the outer channel profile vertically: 1.8 mm at the bottom,
 // tapering smoothly to the original 1.3 mm side entrances at the joint.
 translate([0,0,tie_u-tie_width/2])linear_extrude(height=tie_width)difference(){
  scale([1,1+tie_bottom_extra/(dz/2+tie_outer)])
   offset(r=tie_outer)scale([dx/2,dz/2])circle(r=1);
  offset(r=tie_inner)scale([dx/2,dz/2])circle(r=1);
 }
}
module tie_lid_relief(dx,dz){
 // Clearance over the already tightened strap; head pocket sits above the cable.
 translate([0,0,tie_u-tie_width/2])linear_extrude(height=tie_width)offset(r=tie_outer)scale([dx/2,dz/2])circle(r=1);
}
module tie_head_pocket(x,y,dz){
 // Full rectangular entrance to the joint: the curved bore cannot leave a lip.
 // Retain 5 mm headroom above the cable crown and the existing floor thickness.
 z0=HH-dz/2-tie_head_depth;
 translate([x-tie_head_width/2,y-tie_head_length/2,z0])
  cube([tie_head_width,tie_head_length,HH-z0+.1]);
}
module saddle(x,y,dx,length=neck){translate([x-(dx+6.4)/2,y,0])rr(dx+6.4,length,1.8,HH);}
module half(lid=false){difference(){
 union(){
 intersection(){rr(W,L,3,HH);union(){
  difference(){rr(W,L,3,HH);translate([wall,wall,floor])rr(W-2*wall,L-2*wall,.8,HH);}
  saddle(W/2,0,riser_width,neck+riser_stop_length);
  for(x=centres)saddle(x,L-neck-guide_length,conduit_diameter,neck+guide_length);
  for(p=screws)translate([p[0],p[1],0])cylinder(r=4.1,h=HH);
 }
 }
 if(!lid){rack_positive();guide_fin();}
 }
 // Shell and saddles stop at HH; only the base divider extends above the joint.
 at_port(W/2)riser_bore();
 for(x=centres)at_port(x,true)conduit_bore();
 at_port(W/2)if(lid)tie_lid_relief(riser_width,riser_height);else tie_underpass(riser_width,riser_height);
 for(x=centres)at_port(x,true)if(lid)tie_lid_relief(conduit_diameter,conduit_diameter);else tie_underpass(conduit_diameter,conduit_diameter);
 if(lid){
  lid_fin_clearance();
  tie_head_pocket(W/2,tie_u,riser_height);
  for(x=centres)tie_head_pocket(x,L-tie_u,conduit_diameter);
 }
 for(p=screws)translate([p[0],p[1],0]){
  if(lid){translate([0,0,-.1])cylinder(d=3.3,h=HH+.2);translate([0,0,-.01])cylinder(d1=6.6,d2=3.3,h=1.66);}
  else translate([0,0,HH-pilot_depth])cylinder(d=pilot_diameter,h=pilot_depth+.1);
 }
 if(!lid)rack_holes();
}}
module base(){half(false);}
module lid(){half(true);}
if(part=="base")base();
else if(part=="lid")lid();
else if(part=="layout"){base();translate([W+8+(rack_side=="right"?ear_offset+ear_radius:0),0,0])lid();}
else if(part=="assembly"){base();translate([W,0,H])rotate([0,180,0])lid();}
else assert(false,"Unknown part");
