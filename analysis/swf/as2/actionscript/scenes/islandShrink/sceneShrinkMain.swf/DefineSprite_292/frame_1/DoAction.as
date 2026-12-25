function movePoints()
{
   var _loc4_ = _xmouse - pt0._x;
   var _loc3_ = _ymouse - pt0._y;
   if(_loc3_ < 10)
   {
      _loc3_ = 10;
   }
   t += 0.3;
   pt0.r = Math.atan2(_loc3_,_loc4_) + 0.2 * Math.sin(t);
   ribbon.clear();
   ribbon.lineStyle(lineWidth,lineColor);
   i = 0;
   var _loc2_;
   while(i <= numPoints)
   {
      pt = this["pt" + i];
      if(i > 0)
      {
         pt._x += (pt.pivot._x + spacing * Math.cos(pt.pivot.r) - pt._x) / 2;
         pt._y += (pt.pivot._y + spacing * Math.sin(pt.pivot.r) - pt._y) / 2;
         if(pt.pivot.r < pt.r - 0.1)
         {
            pt.ar = -0.05;
         }
         else if(pt.pivot.r > pt.r + 0.1)
         {
            pt.ar = 0.05;
         }
         else
         {
            pt.ar = 0;
         }
         pt.vr += pt.ar;
         pt.vr *= damp;
         pt.r += pt.vr;
         ribbon.lineStyle(lineWidth,lineColor);
         ribbon.lineTo(pt._x,pt._y - ribbonHeight);
         if(i != numPoints)
         {
            ribbon.lineStyle(lineWidth,lineColor,0);
         }
         ribbon.lineTo(pt._x,pt._y);
         ribbon.lineStyle(lineWidth,lineColor);
         ribbon.endFill();
      }
      _loc2_ = 255 - Math.abs(pt.r) * 35;
      fillColor = rgbToHex(_loc2_ * 93 / 255,_loc2_ * 166 / 255,_loc2_ * 144 / 255);
      if(fillColor < 0)
      {
         fillColor = 0;
      }
      ribbon.beginFill(fillColor);
      ribbon.moveTo(pt._x,pt._y);
      if(Math.abs(pt.r) > 1.5707963267948966 == Math.abs(pt.pivot.r) > 1.5707963267948966)
      {
         ribbon.lineStyle(lineWidth,lineColor,0);
      }
      ribbon.lineTo(pt._x,pt._y - ribbonHeight);
      i++;
   }
}
function rgbToHex(r, g, b)
{
   return r << 16 | g << 8 | b;
}
shape._visible = false;
baseX = 0;
baseY = 0;
spacing = 15;
numPoints = 10;
t = 0;
damp = 0.7;
whipping = false;
ribbonHeight = 15;
fillColor1 = 6137488;
fillColor2 = 4488556;
lineColor = 2179391;
lineWidth = 1.8;
createEmptyMovieClip("ribbon",10000);
onEnterFrame = movePoints;
i = 0;
while(i <= numPoints)
{
   pt = createEmptyMovieClip("pt" + i,i);
   pt.num = i;
   pt._x = baseX + spacing * i;
   pt._y = baseY;
   pt.r = 0.7853981633974483;
   pt.vr = 0;
   pt.ar = 0;
   if(i > 0)
   {
      pt.pivot = this["pt" + (i - 1)];
   }
   i++;
}
