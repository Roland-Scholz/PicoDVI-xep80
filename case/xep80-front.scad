use <SF Atarian System.ttf>

$fn = 20;

thick = 2;
tf = 1.2;

xmax = 250;
ymax = 180+thick;
zmax = 46.1;

ledx = 142;
ledy = 12;

edge=5;
/*
translate([40, 0, 0])
    rotate([180, 0, -90])
        hilfslineal(10);

translate([40, -31.3, 0])
    rotate([180, 0, -90])
        hilfslineal(10);
*/
/*
translate([0, 0, -0.2])
    beschriftung();
*/
translate([0, 0, 1.6])
    rotate([180,0,0]) {
        shape();
    }

//translate([0, 0, -1.8])
//beschriftung();

module shape() {
    
    translate([32-15, 31-1.5, -12])
        holder();
    translate([32-15+94, 31-1.5, -12])
        holder();
    
    
    difference(){
        base_shape();
        
        translate([32, 10, 0])
            switch();
/*
        translate([76, 10, 0])
            switch();
        translate([93.5, 10, 0])
            switch();
        translate([216, 26.5, 0])
            reset();
        
        translate([12.5, 35, 0])
            floppy();
        translate([128, 35, 0])
            floppy();

        translate([ledx, ledy, 0])
            led3();
        translate([ledx+15, ledy, 0])
            led3();
        translate([ledx+2*15, ledy, 0])
            led3();
            
        translate([ledx, ledy+15, 0])
            led3();
        translate([ledx+15, ledy+15, 0])
            led3();
        translate([ledx+2*15, ledy+15, 0])
            led3();
        translate([ledx+3*15, ledy+15, 0])
            led3();
*/        
        
        translate([24, 10+10.5, 0])
            led3();
        translate([84, 10+10.5, 0])
            led3();
        translate([84+17.5, 10+10.5, 0])
            led3();
    }
    
//    translate([edge, zmax-4*thick-edge, -thick])
//        cube([xmax-2*edge-4*thick, 3, 3]);

    translate([edge, 32, -thick])
        cube([xmax-2*edge-4*thick, 3, 3]);

    translate([edge, 6, -thick])
        cube([xmax-2*edge-4*thick, 3, 3]);

    translate([91.3, 8, -thick])
        cube([2.3, 25, 3]);
}

module holder() {
    difference() {
        cylinder(12, 4.5, 4.5);
        cylinder(12, 2.2, 2.2);
    }
}

module led3() {
    linear_extrude(thick)
        circle(1.6); 
}

module led5() {
    linear_extrude(thick)
        circle(2.6); 
}

module floppy() {
    linear_extrude(thick)
        square([102 + 0.1, 26 + 0.1]);
}

module reset() {
    linear_extrude(thick)
        circle(5.5); 
}

module switch() {
    linear_extrude(thick)
        square([15 + 0.3, 21 + 0.3]);
}

module base_shape() {
    
    rotate([0,0,0])
    linear_extrude(1.6)
        base_shape_2d(thick * tf);

}

module base_shape_2d(th) {
    
    echo("width:", xmax-2*th);
    echo("height:", zmax-2*th);
    
    polygon([[0, zmax-edge-2*th], [0, edge], [edge,0], [xmax-edge-2*th, 0], [xmax-2*th, edge], [xmax-2*th, zmax-edge-2*th],[xmax-edge-2*th, zmax-2*th], [edge, zmax-2*th]  ]);
}
module beschriftung() {
    
    
       
    translate([49,-29.5, 0])
        cube([25, 0.6, 0.2]);
    
    translate([49,-11.75, 0])
        cube([25, 0.6, 0.2]);
  
    linear_extrude(0.2){
/*    
    translate([47,-11.5, 0])
    mirror([0,1,0])
    scale([0.1,0.1,0.1])
    import(file = "SALLY-Logo.svg");
            
    translate([127, -25.5, -2 ])
    rotate([180, 0, 0])
    {
        text("Drive        A           B           C          D ", 3
    , "Arial:style=Bold"  );
    }
    
    translate([145, -10, -2 ])
    rotate([180, 0, 0])
    {
        text("DD        FM        Side B", 3
    , "Arial:style=Bold"  );
    }

    translate([210, -16, -2 ])
    rotate([180, 0, 0])
    {
        text("Reset", 3
    , "Arial:style=Bold"  );
    }
*/    

    translate([49, -18, -2])
    rotate([180, 0, 0])
    {
        text("XEP80-III", 6
    , "SF Atarian System:style=Bold"  );
    }
    
    translate([160, -18.5, -2 ])
    rotate([180, 0, 0])
    {
        text("ABBUC", 10, "SF Atarian System:style=Regular");
    }

    translate([22, -28, -2 ])
    rotate([180, 0, 0])
    {
        text("ON -", 3
    , "Arial:style=Bold"  );
    }

    translate([20.00, -10.5, -2 ])
    rotate([180, 0, 0])
    {
        text("OFF -", 3
    , "Arial:style=Bold"  );
    }
    
    translate([33, -5, -2 ])
    rotate([180, 0, 0])
    {
        text("Power                                RX          TX", 3
    , "Arial:style=Bold"  );
    }
}
    
}


module hilfslineal(laenge = 100) {
    %union() { // Das % macht das Lineal transparent und schließt es vom Export aus
        cube([laenge, 5, 1]);
        for (i = [0 : 1 : laenge]) {
            hoehe = (i % 10 == 0) ? 4 : (i % 5 == 0) ? 2.5 : 1.5;
            translate([i, 0, 1]) cube([0.4, hoehe, 0.5]);
        }
    }
}
