minWidth = 150;
maxWidth = 350;
curWidth = minWidth;
maxHeight = 330;
segments = 20;
space = curWidth / segments;
mid = segments / 2;
baseY = 0;
steps = 50;
hStep = maxHeight / steps;
wStep = (maxWidth - minWidth) / steps;
maxOffset = 80;
onEnterFrame = function()
{
   if(baseY < - maxHeight)
   {
      baseY = 0;
      curWidth = minWidth;
   }
   baseY -= hStep;
   curWidth += wStep;
   space = curWidth / segments;
   clear();
   lineStyle(1,3515903,Math.random() * 100);
   offset = 0;
   moveTo((- curWidth) / 2,baseY + Math.random() * offset - offset / 2);
   i = (- segments) / 2;
   while(i <= segments / 2)
   {
      offset = 4 * maxOffset / (1 + Math.abs(mid + Math.abs(i)));
      lineTo(space * i,baseY + Math.random() * offset - offset / 2);
      i++;
   }
};
