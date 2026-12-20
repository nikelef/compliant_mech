// Permanently connected series cells within the original unloaded envelope.
// Other poses illustrate reduced-model coordinates; they are not deformed FEA.
include <../artifacts/connected-cad-parameters.scad>
pose = "unloaded";
show_labels = true;
show_force_arrows = true;
$fn = 24;
nodes = pose == "before" ? nodes_before : pose == "after" ? nodes_after : nodes_unloaded;
ribbon_points = pose == "before" ? ribbon_before_points : pose == "after" ? ribbon_after_points : ribbon_unloaded_points;
A=nodes[0]; B=nodes[1]; C=nodes[2]; D=nodes[3];
upper_z=upper_z_mm;
spring_row=spring_row_mm;
ribbon_row=ribbon_row_mm;
arm_width=3.2;
frame_y=arch_half_height_mm+frame_width_mm/2;
grip_hole_mm=2;

module segment_2d(p,q,width) {
    hull() { translate(p) circle(d=width); translate(q) circle(d=width); }
}
module segment(p,q,width,z=0,thick=depth_mm) {
    translate([0,0,z]) linear_extrude(thick) segment_2d(p,q,width);
}
module path(points,width,z=0,thick=depth_mm) {
    translate([0,0,z]) linear_extrude(thick) union()
        for(i=[0:len(points)-2]) segment_2d(points[i],points[i+1],width);
}
module folded_leaves(x1,x2,y,left_lead=4) {
    pitch=(x2-x1-left_lead-spring_right_lead_mm)/(leaf_legs-1);
    reach=leaf_free_length_mm+leaf_cap_width_mm;
    xs=[for(i=[0:leaf_legs-1]) x1+left_lead+i*pitch];
    color([0.10,0.40,0.65]) translate([0,0,upper_z]) linear_extrude(depth_mm) union() {
        for(sign=[-1,1]) {
            extreme=y+sign*reach;
            for(x=xs) segment_2d([x,y],[x,extreme],leaf_width_mm);
            for(i=[0:leaf_legs-2]) {
                bridge_y=i%2==0 ? extreme : y;
                segment_2d([xs[i],bridge_y],[xs[i+1],bridge_y],leaf_cap_width_mm);
            }
        }
        segment_2d([x1,y],[xs[0],y],leaf_cap_width_mm);
        segment_2d([xs[leaf_legs-1],y],[x2,y],leaf_cap_width_mm);
    }
}
module ribbon_link(x1,x2,y,sign) {
    lead=ribbon_rigid_extension_mm/2;
    start=x1+lead;
    finish=x2-lead;
    points=[for(p=ribbon_points) [start+p[0],y+sign*p[1]]];
    // Taper the rigid end leads into the loop, leaving its flanks free.
    color([0.40,0.45,0.49]) {
        translate([0,0,upper_z]) linear_extrude(depth_mm) {
            polygon([[x1,y-rigid_rail_width_mm/2],[x1,y+rigid_rail_width_mm/2],
                     [start,y+ribbon_width_mm/2],[start,y-ribbon_width_mm/2]]);
            polygon([[finish,y-ribbon_width_mm/2],[finish,y+ribbon_width_mm/2],
                     [x2,y+rigid_rail_width_mm/2],[x2,y-rigid_rail_width_mm/2]]);
        }
        path(points,ribbon_width_mm,upper_z);
    }
}
module strut(p,q) {
    dx=q[0]-p[0];dy=q[1]-p[1];len=sqrt(dx*dx+dy*dy);
    color([0.75,0.31,0.08]) translate(p) rotate([0,0,atan2(dy,dx)])
        linear_extrude(depth_mm) union() {
            translate([0,-hinge_width_mm/2]) square([len,hinge_width_mm]);
            translate([hinge_length_mm,-strut_body_width_mm/2])
                square([len-2*hinge_length_mm,strut_body_width_mm]);
        }
}
module connected_cell() {
    color([0.45,0.48,0.51])
        path([[C,frame_y],[C-frame_back_mm,frame_y],
              [C-frame_back_mm,-frame_y],[C,-frame_y]],frame_width_mm);
    strut([C,arch_half_height_mm],[B,0]);
    strut([C,-arch_half_height_mm],[B,0]);
    color([0.45,0.48,0.51]) {
        // The apex bridge also clears the NEXT cell's frame back.
        translate([B-apex_bridge_width_mm/2,-0.6,0])
            cube([apex_bridge_width_mm,1.2,upper_z+depth_mm]);
        segment([C,-frame_y],[C+c_post_offset_mm,-frame_y],arm_width);
        translate([C+c_post_offset_mm,-frame_y,0]) cylinder(d=arm_width,h=upper_z+depth_mm);
        path([[C+c_post_offset_mm,-frame_y],[C+c_post_offset_mm,-spring_row],
              [C,-spring_row]],arm_width,upper_z);
        segment([A,-ribbon_row],[A,spring_row],arm_width,upper_z);
        segment([B,0],[B,spring_row],arm_width,upper_z);
        segment([D,-spring_row],[D,ribbon_row],arm_width,upper_z);
    }
    // Raised springs and ribbons cross above the lower arch and frame.
    folded_leaves(A,B,spring_row);
    folded_leaves(C,D,-spring_row,spring_left_lead_mm);
    ribbon_link(B,D,ribbon_row,1);
    ribbon_link(A,C,-ribbon_row,-1);
}
module connected_body() {
    difference() {
        union() {
            for(i=[0:cell_count-1]) translate([i*D,0,0]) connected_cell();
            color([0.45,0.48,0.51]) {
                segment([-7,0],[0,0],5,upper_z);
                segment([cell_count*D,0],[cell_count*D+7,0],5,upper_z);
            }
        }
        for(x=[0,cell_count*D]) translate([x,0,upper_z-1]) cylinder(d=grip_hole_mm,h=depth_mm+2);
        // Clearance below A: a grip pin must not also engage the C frame.
        translate([0,0,-1]) cylinder(d=4,h=depth_mm+2);
    }
}
module annotations() {
    if(show_labels) color([0.12,0.12,0.12]) {
        for(pair=[[0,"A"],[cell_count*D,"D"]])
            translate([pair[0],-5,upper_z+depth_mm+1]) linear_extrude(0.5)
                text(pair[1],size=3,halign="center");
        for(i=[0:cell_count-1]) translate([(i+0.5)*D,31,upper_z+depth_mm+1])
            linear_extrude(0.5) text(str(i+1),size=3,halign="center");
    }
    if(show_force_arrows) color([0.12,0.12,0.12]) {
        translate([-10,0,upper_z+depth_mm+1]) linear_extrude(0.5)
            polygon([[0,0],[4,2],[4,0.8],[9,0.8],[9,-0.8],[4,-0.8],[4,-2]]);
        translate([cell_count*D+10,0,upper_z+depth_mm+1]) linear_extrude(0.5)
            polygon([[0,0],[-4,2],[-4,0.8],[-9,0.8],[-9,-0.8],[-4,-0.8],[-4,-2]]);
    }
}
connected_body();
annotations();
