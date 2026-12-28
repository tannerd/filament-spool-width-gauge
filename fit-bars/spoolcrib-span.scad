// SpoolCrib · US SAMLA / HDX checking bars · 28 December 2026
// Original design. Print for personal use. Digital prototype, no physical test.
// Millimetres. Print flat as supplied at 100%. Test the pair first.
// Drop the sockets over the tabs from above. Never force a joint.
// Press flat shoulders together. Check assembled length against a ruler.
// Compact option for short print beds. Stock dimensions only.
// 71 + 69 + 69 + 71 = 280. Use all three 69s for 349.
// Print minirow and miniacross instead of plate.
// Markings give shoulder span. The tab projects past this dimension.
// 140 + 140 = 280. Add 69 in the middle for 349.
// 103 + 103 = 206. Add both 101s in the middle for 408.
part = "plate"; // [plate,trial,minirow,miniacross,row,across,add69,add101,assembled280,assembled349,assembled206,assembled408]
play = 0.35; // [0.15:0.05:0.65]
thickness = 3.2;
relief = 0.6;
// Recalculate pitch for another spool. Custom spans round up to whole mm.
// Diameter and rim width are independent, 2 mm gaps and 3 mm per face.
rim = 67;
diameter = 200;
gap = 2;
margin = 3;
assert(play >= 0.15 && play <= 0.65);
assert(thickness>=2 && relief>=0.4);
row = ceil((4*rim+3*gap+2*margin)/2);
outer = ceil(diameter/2+margin);
bridge = ceil(diameter/2+gap/2);
step = ceil(rim+gap);
assert(min(row,step,outer,bridge)>=40 && max(row,step,outer,bridge)<=999);

module digit(number){
  // Seven segments. Overlap the base for a single manifold part.
  masks=[[0,1,2,3,4,5],[1,2],[0,1,3,4,6],[0,1,2,3,6],
    [1,2,5,6],[0,2,3,5,6],[0,2,3,4,5,6],[0,1,2],[0,1,2,3,4,5,6],[0,1,2,3,5,6]];
  boxes=[[0,8,5,1.2],[3.8,4.1,1.2,5.1],[3.8,0,1.2,5.1],[0,0,5,1.2],
         [0,0,1.2,5.1],[0,4.1,1.2,5.1],[0,4,5,1.2]];
  for(i=masks[number]) let(b=boxes[i])
    translate([b[0],b[1],thickness-0.2])cube([b[2],b[3],relief+0.2]);
}
module label(n){
  s=str(n);
  translate([n/2-(7*len(s)-2)/2,4.9,0])
    for(i=[0:len(s)-1])translate([7*i,0,0])digit(ord(s[i])-48);
}
module bar(len,slot,tongue){
  // Single Z extrusion, no horizontal bridge. Sloped flanks widen by
  // 2.25 mm per side over 9 mm. The closed end also has clearance.
  c=play;
  linear_extrude(height=thickness,convexity=8)
    polygon(concat([[0,0],[len,0]],
      tongue?[[len,5.75],[len+9,3.5],[len+9,15.5],[len,13.25]]:[],
      [[len,19],[0,19]],
      slot?[[0,13.25+c],[9+c,15.5+1.25*c],[9+c,3.5-1.25*c],[0,5.75-c]]:[]));
  label(len);
}
module pair(size,extra,count){
  bar(size,false,true);
  if(count>0)for(i=[0:count-1])translate([size+i*extra,0,0])bar(extra,true,true);
  translate([size+count*extra,0,0])bar(size,true,false);
}
if(part=="plate"||part=="row"){
 bar(row,false,true);
 translate([0,22,0])bar(row,true,false);
}
if(part=="plate"||part=="across")translate([0,part=="plate"?44:0,0]){
 bar(outer,false,true);
 translate([0,22,0])bar(outer,true,false);
}
if(part=="plate"||part=="add69")translate([0,part=="plate"?88:0,0])bar(step,true,true);
if(part=="plate"||part=="add101")translate([0,part=="plate"?110:0,0])
 for(i=[0:1])translate([0,i*22,0])bar(bridge,true,true);
if(part=="trial"){
 bar(25,false,true);
 translate([0,22,0])bar(25,true,false);
}
if(part=="assembled280")pair(row,step,0);
if(part=="assembled349")pair(row,step,1);
if(part=="assembled206")pair(outer,bridge,0);
if(part=="assembled408")pair(outer,bridge,2);

if(part=="minirow"){
 assert(rim==67 && diameter==200 && gap==2 && margin==3);
 bar(71,false,true);
 translate([0,22,0])bar(71,true,false);
 for(i=[2:4])translate([0,i*22,0])bar(69,true,true);
}
if(part=="miniacross"){
 assert(rim==67 && diameter==200 && gap==2 && margin==3);
 bar(103,false,true);
 translate([0,22,0])bar(103,true,false);
 for(i=[2:3])translate([0,i*22,0])bar(101,true,true);
}
if(part=="assembledmini4")pair(71,69,2);
if(part=="assembledmini5")pair(71,69,3);
