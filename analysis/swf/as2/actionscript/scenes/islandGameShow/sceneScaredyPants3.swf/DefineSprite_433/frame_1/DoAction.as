function movePoints()
{
   t += 0.1 + Math.abs(_parent._parent.vx / 40) + Math.abs(_parent._parent.windX / 2);
   pt0.r = - _parent._parent.windX + _parent._parent.vx / 10 + 1.5707963267948966 + 0.2 * Math.sin(t);
   _rotation = - _parent._rotation;
   ribbon.clear();
   ribbon.lineStyle(lineWidth,lineColor);
   i = 0;
   var _loc3_;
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
      _loc3_ = 255 - Math.abs(pt.r) * 35;
      fillColor = rgbToHex(_loc3_ * 201 / 255,_loc3_ * 69 / 255,_loc3_ * 69 / 255);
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
spacing = 10;
numPoints = 8;
t = Math.random() * 6;
damp = 0.7;
whipping = false;
ribbonHeight = 15;
fillColor = 13190469;
lineColor = 4133394;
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
