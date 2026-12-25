function init()
{
   lineSize._xscale = 0;
   onEnterFrame = drawLines;
}
function drawLines()
{
   w = lineSize._xscale;
   h = lineSize._yscale;
   clear();
   i = 1;
   while(i <= numLines)
   {
      lineNum = Math.floor(Math.random() * lineColors.length);
      lineColor = lineColors[lineNum];
      lineStyle(Math.ceil(Math.random() * 8) + 4,lineColor);
      randomY = Math.random() * h - h / 2;
      moveTo(0,randomY);
      lineTo(- w,randomY);
      i++;
   }
}
lineColors = [2236962,4473924,7829367,6246280,10180173,13421772,4746300];
numLines = 40;
