/*
 Backfire Helix — Discovery Dish adapter v0.7, local M3 reinforcement study (2026-11-05)
 Length 127 mm; main cavity 55 x 50 mm over 90 mm axial section,
 with an 8-mm joining-flange transition to a Ø45 opening on the PCB side.
 V0.7 adds three tapered inner reinforcement islands around the insert bores.
 3 M3 blind insert pockets are aligned to the Digitelektro 6-turn helix STL.

 WARNING: THIS IS A PROTOTYPE, NOT A PRODUCTION-VERIFIED MECHANICAL DESIGN.
 • Ø4.8 x 5 insert pockets are provisional and depend on insert brand and print.
 • Even in V0.7, Ø45 mouth and PCD 51.5 give only 0.85 mm nominal
   ligament at Z=0: 25.75 - 22.5 - 2.4. Reinforcement improves the
   deeper sections but NOT that exact interface. Verify heat-set inserts.
 • Inner islands locally reduce unobstructed aperture just BEHIND the Ø45
   PCB-face mouth; Ø45 is NOT a guaranteed clear cylinder through the flange.
   Clearance-test the actual SMA connector, fingers/wrench and filter.
 • The proposed Sysmocom filter MUST be clearance-tested: its 94-mm overall
   length, connector access and mounting tabs may not fit the tapered throat.
 • 55x50 clear rectangular cavity in the straight 90-mm section;
   the last 8 mm tapers toward the Ø45 PCB-face SMA mouth.
 • External bosses enlarge the diameter at the mating flange: ensure they
   do not collide with the existing helix frame or reflector/PCB.
 • Try a printed fit sample first: Ø20.3 bore on Ø20–20.1 dish tube.
 Units: millimetres. Helix assembly coordinates X/Y=30.31, mating plane Z=0.
 The extension occupies Z=-127 to 0, automatically aligned on import.
*/
$fn=144;
// cavity and housing
inside_x=55;
inside_y=50;
wall=3;
straight_length=90;
// parabolic dish mount
neck_bore=20.3;
neck_outer=32;
neck_lip_length=4;
cone_length=25;
// mating interface
flange_h=8;
flange_d=60.62;
throat_d=45;
bolt_pcd=51.5;
bolt_angle=30;
insert_d=4.8;
insert_depth=5;
// stiffening local bosses, extending outwards around the screws
boss_d=14.0;
boss_start_below_flange=13;
// joining collar to avoid an abrupt square-to-flange transition
outer_blend_start=4;
EPS=0.06;

z_housing=neck_lip_length+cone_length;  // 29
z_flange=z_housing+straight_length;     // 119
length_total=z_flange+flange_h;         // 127
assert(length_total==127);
assert(inside_x+2*wall>flange_d);

module rect_slice(x,y,thick=0.1) { cube([x,y,thick],center=true); }
module rect_prism(x,y,z,h) {
 translate([0,0,z+h/2]) cube([x,y,h],center=true);
}
module screw_at(i) {
 a=bolt_angle+i*120;
 translate([(bolt_pcd/2)*cos(a),(bolt_pcd/2)*sin(a),0]) children();
}
module outside() {
 union(){
   cylinder(d=neck_outer,h=neck_lip_length);
   // flare from the round 32-mm neck to rectangular housing, joined by hull
   hull(){
     translate([0,0,neck_lip_length]) cylinder(d=neck_outer,h=0.15);
     translate([0,0,z_housing]) rect_slice(inside_x+2*wall,inside_y+2*wall,0.15);
   }
   rect_prism(inside_x+2*wall,inside_y+2*wall,z_housing,straight_length);
   // flange + expanded external collar surrounding the square corners
   hull(){
     translate([0,0,z_flange-outer_blend_start]) rect_slice(inside_x+2*wall,inside_y+2*wall,0.2);
     translate([0,0,length_total-0.2]) cylinder(d=flange_d,h=0.2);
   }
   translate([0,0,z_flange]) cylinder(d=flange_d,h=flange_h);
   // axial reinforcing bosses around the three original M3 insert centers
   for(i=[0:2]) screw_at(i) {
     // stiffening rib connecting housing to mating plane, exterior of cavity
     hull(){
       translate([0,0,z_flange-boss_start_below_flange]) cylinder(d=boss_d-2,h=0.4);
       translate([0,0,length_total-0.4]) cylinder(d=boss_d,h=0.4);
     }
   }
 }
}
// Isolated inner 'islands' of solid material around the M3 pocket axes.
// These are SUBTRACTED from the cavity tool, then the Ø4.8 holes are
// subtracted from the final solid. The pocket walls therefore survive
// the otherwise destructive rectangular-to-round hull transition.
// On the mating face the Ø45 opening remains circular (radius 22.5);
// island radius 3.20 is < 25.75-22.50 = 3.25 mm.
// Deeper in the 8-mm transition the island radius grows to strengthen
// the three heat-set insert housings, especially the original lower M3.
module inner_islands() {
  for (i=[0:2]) screw_at(i) {
    hull() {
      translate([0,0,z_flange-0.02]) cylinder(r=5.6,h=0.12);
      translate([0,0,z_flange+4.0]) cylinder(r=4.8,h=0.12);
    }
    hull() {
      translate([0,0,z_flange+4.0]) cylinder(r=4.8,h=0.12);
      translate([0,0,length_total-0.12]) cylinder(r=3.20,h=0.12);
    }
  }
}
module cavity() {
 difference() {
 union(){
   // Ø20.3 constant through neck + conical transition, 29-mm insertion
   translate([0,0,-EPS]) cylinder(d=neck_bore,h=z_housing+EPS+0.1);
   // Main cavity: 55 x 50 over 90 mm (from Z=29 to Z=119)
   rect_prism(inside_x,inside_y,z_housing-0.1,straight_length+0.2);
   // Internal transition over the 8-mm flange thickness.
   // Full access to PCB/SMA via Ø45 aperture at mating plane Z=0.
   hull(){
     translate([0,0,z_flange-0.1]) rect_slice(inside_x,inside_y,0.15);
     translate([0,0,length_total+EPS]) cylinder(d=throat_d,h=0.15);
   }
 }
 // Remove the island shapes FROM the cavity cutter, thereby retaining
 // solid printed material around each Ø4.8 hole in the finished adapter.
 inner_islands();
 }
}
module screw_pockets() {
 for(i=[0:2]) screw_at(i)
   translate([0,0,length_total-insert_depth])
     cylinder(d=insert_d,h=insert_depth+EPS);
}

translate([30.31,30.31,-length_total]) difference(){
 outside();
 cavity();
 screw_pockets();
}
echo(str("V07 total=",length_total,"mm, rectangular cavity ",inside_x,"x",inside_y,"x",straight_length,
 ", flange throat Ø",throat_d,", M3 PCD=",bolt_pcd));
