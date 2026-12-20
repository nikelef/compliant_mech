$fn=24;
metal_color=[0.56,0.60,0.66];
polymer_color=[0.03,0.40,0.75];
nodes=pose=="before" ? nodes_before : pose=="after" ? nodes_after : nodes_unloaded;
loops=pose=="before" ? loops_before : pose=="after" ? loops_after : loops_unloaded;
frame_y=arch_half_height_mm+frame_width_mm/2;

module seg2(p,q,w) {
    hull() { translate(p) circle(d=w); translate(q) circle(d=w); }
}
module path2(points,w) {
    union() for(i=[0:len(points)-2]) seg2(points[i],points[i+1],w);
}
module path(points,w,z=0,depth=depth_mm) {
    translate([0,0,z]) linear_extrude(depth) path2(points,w);
}
function smooth(t)=3*t*t-2*t*t*t;

module leaves(x1,x2,y,left) {
    delta=x2-x1-outer_span_mm;
    xs=x1+left; xe=x2-spring_right_lead_mm;
    reach=leaf_free_length_mm+leaf_cap_width_mm;
    for(sign=[-1,1]) {
        one=[for(j=[0:12]) [xs+delta/2*smooth(j/12),y+sign*reach*j/12]];
        two=[for(j=[0:12]) [xe-delta/2+delta/2*smooth(j/12),y+sign*reach*(1-j/12)]];
        path(one,leaf_width_mm,upper_z_mm);
        path(two,leaf_width_mm,upper_z_mm);
        path([one[12],two[0]],leaf_cap_width_mm,upper_z_mm);
    }
    path([[x1,y],[xs,y]],leaf_cap_width_mm,upper_z_mm);
    path([[xe,y],[x2,y]],leaf_cap_width_mm,upper_z_mm);
}
module arch_strut(p,q,w,neck_length) {
    dx=q[0]-p[0];dy=q[1]-p[1];len=sqrt(dx*dx+dy*dy);
    translate(p) rotate([0,0,atan2(dy,dx)]) linear_extrude(depth_mm) union() {
        // Extra 1 mm anchor ends permanently overlap the rigid carrier.
        translate([-1,-w/2]) square([len+2,w]);
        translate([neck_length,-strut_body_width_mm/2])
            square([len-2*neck_length,strut_body_width_mm]);
    }
}
module metal_cell(n) {
    A=n[0];B=n[1];C=n[2];D=n[3];
    path([[C,frame_y],[C-frame_back_mm,frame_y],[C-frame_back_mm,-frame_y],[C,-frame_y]],frame_width_mm);
    translate([B-apex_bridge_width_mm/2,-0.6,0]) cube([apex_bridge_width_mm,1.2,upper_z_mm+depth_mm]);
    path([[C,-frame_y],[C+c_post_offset_mm,-frame_y]],arm_width_mm);
    translate([C+c_post_offset_mm,-frame_y,0]) cylinder(d=arm_width_mm,h=upper_z_mm+depth_mm);
    path([[C+c_post_offset_mm,-frame_y],[C+c_post_offset_mm,-spring_row_mm],[C,-spring_row_mm]],arm_width_mm,upper_z_mm);
    path([[A,-ribbon_row_mm],[A,spring_row_mm]],arm_width_mm,upper_z_mm);
    path([[B,0],[B,spring_row_mm]],arm_width_mm,upper_z_mm);
    path([[D,-spring_row_mm],[D,ribbon_row_mm]],arm_width_mm,upper_z_mm);
    for(pair=[[A,C,-ribbon_row_mm],[B,D,ribbon_row_mm]]) {
        x1=pair[0];x2=pair[1];y=pair[2];
        translate([0,0,upper_z_mm]) linear_extrude(depth_mm) {
            polygon([[x1,y-rigid_rail_width_mm/2],[x1,y+rigid_rail_width_mm/2],
                     [x1+ribbon_lead_mm,y+ribbon_width_mm/2],[x1+ribbon_lead_mm,y-ribbon_width_mm/2]]);
            polygon([[x2-ribbon_lead_mm,y-ribbon_width_mm/2],[x2-ribbon_lead_mm,y+ribbon_width_mm/2],
                     [x2,y+rigid_rail_width_mm/2],[x2,y-rigid_rail_width_mm/2]]);
        }
    }
}
module polymer_cell(n,i) {
    A=n[0];B=n[1];C=n[2];D=n[3];
    neck_length = is_undef(hinge_lengths_mm) ? hinge_length_mm : hinge_lengths_mm[i];
    arch_strut([C,arch_half_height_mm],[B,0],hinge_widths_mm[i],neck_length);
    arch_strut([C,-arch_half_height_mm],[B,0],hinge_widths_mm[i],neck_length);
    leaves(A,B,spring_row_mm,4);
    leaves(C,D,-spring_row_mm,spring_left_lead_mm);
    for(pair=[[A,C,-ribbon_row_mm,-1],[B,D,ribbon_row_mm,1]]) {
        points=[for(p=loops[i]) [pair[0]+ribbon_lead_mm+p[0],pair[2]+pair[3]*p[1]]];
        path(points,ribbon_width_mm,upper_z_mm);
    }
}
module metal_body() {
    difference() {
        union() {
            for(n=nodes) metal_cell(n);
            path([[-7,0],[0,0]],5,upper_z_mm);
            end=nodes[cell_count-1][3];
            path([[end,0],[end+7,0]],5,upper_z_mm);
        }
        end=nodes[cell_count-1][3];
        extra=is_undef(outboard_pin_offset_mm) ? [] : [-outboard_pin_offset_mm,end+outboard_pin_offset_mm];
        for(x=concat([0,end],extra))
            translate([x,0,upper_z_mm-1]) cylinder(d=2,h=depth_mm+2);
    }
}
module polymer_body() {
    // A voxel cannot belong to two print materials. The rigid carrier owns
    // each permanent joint's former overlap; polymer fills the remainder.
    // This partitions the existing body without changing its outer shape.
    difference() {
        union() for(i=[0:cell_count-1]) polymer_cell(nodes[i],i);
        metal_body();
    }
}
if(material_view=="all" || material_view=="metal") color(metal_color) metal_body();
if(material_view=="all" || material_view=="polymer") color(polymer_color) polymer_body();
if(show_labels) for(i=[0:cell_count-1]) color([0.1,0.1,0.1])
    translate([(nodes[i][0]+nodes[i][3])/2,31,6]) linear_extrude(.3)
        text(str(i+1,": ",is_undef(hinge_lengths_mm) ? hinge_widths_mm[i] : hinge_lengths_mm[i]," mm"),size=2.4,halign="center");
