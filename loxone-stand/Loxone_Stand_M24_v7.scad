// =====================================================================
//  Loxone tabletop stand v7: two bottom-loading M24 ballast pockets.
//  Recovered v3 mounting face retained; check fit to the actual device.
//
//  Originální montážní rámeček Loxone (000455 bílý / 000456 antracit)
//  se přišroubuje do čelní plochy a přístroj na něj cvakne stejně
//  jako na zeď.
//
//  Kóty čelní plochy odměřené z výkresu v datasheetu 100563:
//     šířka 84,4 mm   výška po sklonu 85,4 mm   sklon 60,4 st.
//     šrouby 60 mm od sebe, přesně ve středu plochy
//
//  Jednotky: mm.  Otevři v OpenSCAD, uprav parametry, F6, exportuj STL.
// =====================================================================


/* [ Co vygenerovat ] */
// stand / cover = printable parts; both = print layout.
// nuts / section / section_nuts / pocket_voids = preview and validation only.
part = "stand";              // ["stand","cover","both"]


/* [ Šrouby montážního rámečku ] */
// vodorovná rozteč -- odměřeno z výkresu; rámeček má podélné drážky,
// takže pár desetin sem tam se srovná při montáži
screw_dx      = 60;
// svislá rozteč; 0 = jen dva vodorovné otvory, jinak 4-otvorový vzor
screw_dy      = 0;
// průměr díry pro samořezný šroub (2,9 pro M3,5 / 2,5 pro M3)
screw_pilot   = 2.9;
screw_depth   = 16;
// true = místo pilotních děr otvory pro mosazné vsuvky M3 (heat-set)
use_inserts   = false;
insert_d      = 4.2;
insert_depth  = 6.5;


/* [ Volitelné zapuštění rámečku ] */
bracket_recess = 0;         // 0 = plochá čelní plocha, rámeček leží na povrchu
bracket_w      = 71;        // šířka rámečku -- změř si posuvkou
bracket_h      = 71;        // výška rámečku -- změř si posuvkou


/* [ Geometrie -- podle výkresu 100563 ] */
tilt       = 60.4; // sklon čelní plochy
face_len   = 85.4; // VÝŠKA čelní plochy po sklonu
width      = 84.4; // ŠÍŘKA čelní plochy
front_lip  = 6.3;  // svislá čelní hrana dole (dopočet na výšku 80,6)
depth      = 89.4; // celková hloubka podstavy
back_h     = 12;   // výška zadní hrany
edge_r     = 1.2;  // radius of the remaining side-profile corners
bottom_chamfer = 1.2; // front and rear base edges: 45 degrees, 1.2 mm legs


/* [ Větrací otvor a kabel ] */
// Rovnostranný trojúhelník ve středu čelní plochy, špičkou nahoru.
// Spodní strana má délku původních větracích štěrbin. Horní hrany mají
// přesah 41 st. od svislice a strop dutiny za nimi jen 26 st., takže se
// celý otvor tiskne bez podpory.
vent_side  = 42;   // délka spodní strany trojúhelníku
vent_depth = 18;   // hloubka větracího prostoru za čelní plochou
cable_hole = true; // kanálek z větracího prostoru do komory a ven vzadu
cable_d    = 14;

/* [ Rear cable retainer ] */
// Viewed FROM BEHIND: support starts on the left (+X); gap stays on the right (-X).
// Nominal outlet: 14 mm wide, 6 mm high. Integral L support, printed on the bed.
cable_support_t = 1.5;
cable_support_gap = 2.5;
cable_lip_h = 1.5; // additional height above the support: 3 mm total
cable_lip_w = 1.5;
cable_support_cover_gap = 0.2; // stop just before the cover recess
// Keep the full support thickness inside the chamfered bottom rear edge.
cable_support_setback = bottom_chamfer;


/* [ Cable chamber and feet ] */
// Central cable chamber, separated from two bottom-loading pockets.
// Keep the electrical cable out of the ballast pockets.
pocket_w     = 28.8; // cable chamber; bottom openings stay separated by solid walls
pocket_d     = 40;
pocket_h     = 30;   // celková hloubka komory
pocket_str   = 10;   // rovná část u dna, nad ní začíná sražení
pocket_top_w = 20;   // rozměr stropu komory
pocket_top_d = 12;
pocket_y     = 50;   // poloha středu komory v ose hloubky
cover_t      = 3;
cover_gap    = 0.35;

foot_d     = 10;   // zapuštění pro samolepicí silikonové nožičky
foot_depth = 1.2;
foot_x     = 36;   // odsazení nožiček od střední osy
foot_y_f   = 9;
foot_y_b   = 83;

/* [ Ballast pockets ] */
// M24 regular hex nuts: 36 mm across flats. ISO 4032 height up to 21.5 mm.
// DIN 934 M24 nuts are lower (up to 19 mm) and also fit.
nut_af = 36;
nut_height = 21.5;
// Total extra across-flats size (0.15 mm per flat). Use adhesive if loose.
nut_clearance = 0.30;
nut_depth_clearance = 0.30;
nut_y = 53.5;
nut_z = 19;
nut_side_wall = 2.8; // closed outer side wall; 2.5 mm minimum at bottom chamfer
nut_entry_chamfer = 0.30;

$fn = 64;


// ---------------------------------------------------------------------
//  Odvozené hodnoty
// ---------------------------------------------------------------------
face_dy = face_len * cos(tilt);
face_dz = face_len * sin(tilt);
top_z   = front_lip + face_dz;
u_c     = face_len / 2;               // střed čelní plochy po sklonu
ledge_w = pocket_w + 0.6; // cover rests mainly on the original 3 mm front/rear ledges

// Extend the support along the full rear passage, leaving clearance to the lid recess.
cable_support_depth = depth - cable_support_setback
    - (pocket_y + pocket_d/2 + cover_t + cable_support_cover_gap);

echo(str(">> vyska ", top_z, "   pudorys ", width, " x ", depth));
echo(str(">> celni plocha ", width, " x ", face_len, " pri ", tilt, " st."));


// ---------------------------------------------------------------------
//  Lokální systém na čelní ploše:
//  u = vzdálenost po sklonu ode dna, v = poloha na šířku,
//  lokální +Z míří ven z plochy
// ---------------------------------------------------------------------
module on_face(u, v = 0) {
    translate([v, u * cos(tilt), front_lip + u * sin(tilt)])
        rotate([tilt, 0, 0])
            children();
}


// ---------------------------------------------------------------------
//  Těleso -- plný klín, výplň si řeší slicer
// ---------------------------------------------------------------------
side_profile = [
    [0,       0],
    [0,       front_lip],
    [face_dy, top_z],
    [depth,   back_h],
    [depth,   0]
];

module body() {
    translate([-width/2, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = width)
                intersection() {
                    offset(r = edge_r) offset(delta = -edge_r)
                        polygon(side_profile);
                    // Trim only the two lower rounds to straight 45-degree faces.
                    // Equal chamfer/radius preserves the original tangent endpoints.
                    polygon([[0,bottom_chamfer],[0,front_lip],
                        [face_dy,top_z],[depth,back_h],[depth,bottom_chamfer],
                        [depth-bottom_chamfer,0],[bottom_chamfer,0]]);
                }
}


// ---------------------------------------------------------------------
//  Otvory v čelní ploše
// ---------------------------------------------------------------------
module screw_positions() {
    ys = (screw_dy == 0) ? [0] : [-screw_dy/2, screw_dy/2];
    for (v = [-screw_dx/2, screw_dx/2], dy = ys)
        on_face(u_c + dy, v) children();
}

module screw_holes() {
    screw_positions() {
        translate([0, 0, -screw_depth])
            cylinder(d = screw_pilot, h = screw_depth + 0.2);
        if (use_inserts)
            translate([0, 0, -insert_depth])
                cylinder(d = insert_d, h = insert_depth + 0.2);
    }
}

module bracket_pocket() {
    if (bracket_recess > 0)
        on_face(u_c)
            translate([0, 0, -bracket_recess])
                cube([bracket_w, bracket_h, bracket_recess * 2], center = true);
}


// ---------------------------------------------------------------------
//  Větrací otvor: rovnostranný trojúhelník, spodní strana vodorovně,
//  špička vzhůru po sklonu. Vytažený kolmo do těla vytvoří prostor
//  za přístrojem, kam dýchá čidlo.
// ---------------------------------------------------------------------
vent_h    = vent_side * sqrt(3) / 2;   // výška trojúhelníku
vent_base = u_c - vent_h / 2;          // poloha spodní strany po sklonu

module vent_triangle() {
    on_face(vent_base)
        translate([0, 0, -vent_depth])
            linear_extrude(vent_depth + 1)
                polygon([[-vent_side/2, 0], [vent_side/2, 0], [0, vent_h]]);
}


// ---------------------------------------------------------------------
//  Kabel: z větracího prostoru šikmo dolů do zátěžové komory
//  a odtud výřezem v zadní hraně ven. Zároveň to je odvětrání.
// ---------------------------------------------------------------------
module cable_route() {
    if (cable_hole) {
        hull() {
            on_face(u_c - 6) translate([0, 0, -(vent_depth - 2)])
                cylinder(d = cable_d, h = 6);
            translate([0, pocket_y - 6, pocket_h - 9]) cylinder(d = cable_d, h = 10);
        }
        // vývod vzadu
        translate([-cable_d/2, pocket_y + pocket_d/2 - 4, -1])
            cube([cable_d, depth - pocket_y - pocket_d/2 + 6, 7]);
    }
}


// Integral L-shaped support located at the rear cable outlet.
// A 1 mm overlap into the left wall makes the support part of the same solid.
module cable_retainer() {
    if (cable_hole) {
        tip_x = -cable_d/2 + cable_support_gap;
        y = depth - cable_support_setback - cable_support_depth;
        assert(cable_support_gap > 0 && cable_support_gap + cable_lip_w < cable_d);
        assert(cable_support_t > 0 && cable_support_t + cable_lip_h < 6);
        assert(y > pocket_y + pocket_d/2 + cover_t,
            "Cable retainer must stay clear of the chamber cover");
        translate([tip_x,y,0])
            cube([cable_d-cable_support_gap+1,cable_support_depth,cable_support_t]);
        translate([tip_x,y,cable_support_t])
            cube([cable_lip_w,cable_support_depth,cable_lip_h]);
    }
}

// ---------------------------------------------------------------------
//  Central cable chamber with a tapered roof
// ---------------------------------------------------------------------
module weight_pocket() {
    hull() {
        translate([0, pocket_y, pocket_str/2 - 1])
            cube([pocket_w, pocket_d, pocket_str + 2], center = true);
        translate([0, pocket_y, pocket_h - 0.5])
            cube([pocket_top_w, pocket_top_d, 1], center = true);
    }
    // osazení pro víčko
    translate([0, pocket_y, cover_t/2 - 0.5])
        cube([ledge_w, pocket_d + 2*cover_t, cover_t + 1], center = true);
}

// Two closed-side slots are open ONLY through the underside.
// Nuts remain vertical, with threaded axes across the stand, and move up
// from the bottom. The upper profile supports the hex and has a 45-degree
// peaked roof to avoid a broad unsupported horizontal ceiling.
function nut_section(af) = let(r=af/sqrt(3),h=af/2)
    [[r,-nut_z-1],[r,0],[r/2,h],[0,h+r/2],[-r/2,h],[-r,0],[-r,-nut_z-1]];
module yz_at(x) {
    translate([x,nut_y,nut_z]) rotate([90,0,90]) children();
}
module one_nut_pocket() {
    af=nut_af+nut_clearance;
    length=nut_height+nut_depth_clearance;
    outer=width/2-nut_side_wall;
    inner=outer-length;
    assert(inner-nut_entry_chamfer-ledge_w/2 >= 2.5,
        "Nut slots leave less than 2.5 mm to the bottom cable chamber");
    assert(nut_side_wall-nut_entry_chamfer >= 2.5,
        "Nut slots leave less than 2.5 mm at the outside wall");
    yz_at(inner) linear_extrude(length) polygon(nut_section(af));
    // Lead-in on the underside only; both side faces remain closed.
    hull() {
        translate([(inner+outer)/2,nut_y,-0.1])
            linear_extrude(0.1) square([length+2*nut_entry_chamfer,
                2*af/sqrt(3)+2*nut_entry_chamfer],center=true);
        translate([(inner+outer)/2,nut_y,0.6])
            linear_extrude(0.01) square([length,2*af/sqrt(3)],center=true);
    }
}
module nut_pockets() {
    one_nut_pocket();
    mirror([1,0,0]) one_nut_pocket();
}
// Thread and chamfers are omitted from this fit envelope. Never print as ballast.
module one_reference_nut() {
    yz_at(width/2-nut_side_wall-nut_height-nut_depth_clearance/2)
        linear_extrude(nut_height)
            difference() {
                polygon([for(i=[0:5]) [nut_af/sqrt(3)*cos(i*60),nut_af/sqrt(3)*sin(i*60)]]);
                circle(d=24);
            }
}
module reference_nuts() {
    one_reference_nut(); mirror([1,0,0]) one_reference_nut();
}
module back_half() {
    translate([-100,nut_y,-1]) cube([200,200,200]);
}
module feet() {
    for (x = [-1, 1], y = [foot_y_f, foot_y_b])
        translate([x * foot_x, y, -0.1])
            cylinder(d = foot_d, h = foot_depth + 0.1);
}


// ---------------------------------------------------------------------
//  Sestavení
// ---------------------------------------------------------------------
module stand_without_retainer() {
    difference() {
        body();
        screw_holes();
        bracket_pocket();
        vent_triangle();
        cable_route();
        weight_pocket();
        nut_pockets();
        feet();
    }
}

module stand() {
    union() {
        stand_without_retainer();
        cable_retainer();
    }
}

module cable_detail() {
    intersection() {
        stand();
        translate([-10,pocket_y+pocket_d/2+cover_t-1,-0.1])
            cube([20,depth-(pocket_y+pocket_d/2+cover_t-1)+0.2,9.1]);
    }
}

module cover() {
    difference() {
        cube([ledge_w - cover_gap,
              pocket_d + 2*cover_t - cover_gap,
              cover_t], center = true);
        translate([0, 0, -cover_t/2 - 0.1])
            cylinder(d = 8, h = 1.2);   // důlek na vypáčení
    }
}


if (part == "cable_detail") cable_detail();
else if (part == "nuts") reference_nuts();
else if (part == "section") intersection() { stand(); back_half(); }
else if (part == "section_nuts") intersection() { reference_nuts(); back_half(); }
else if (part == "pocket_voids") intersection() { nut_pockets(); body(); }
else if (part == "cable_void") weight_pocket();
else if (part == "stand") stand();
else if (part == "cover") translate([0, 0, cover_t/2]) cover();
else {
    stand();
    translate([width/2 + (pocket_d + 2*cover_t)/2 + 16, depth/2, cover_t/2])
        rotate([0, 0, 90]) cover();
}
