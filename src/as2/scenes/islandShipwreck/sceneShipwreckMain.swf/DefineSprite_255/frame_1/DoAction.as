pointCount = 1000000;
accelY = -0.2;
accelX = 0.05;
span = 0;
wait = 0;
lineColor = 16777215;
lineStartWidth = 20;
onEnterFrame = function()
{
   wait++;
   if(wait > 4)
   {
      wait = 0;
      span++;
      pointCount--;
      pt = createEmptyMovieClip("pt" + pointCount, pointCount);
      pt.num = pointCount;
      pt.velX = Math.random() * 2 - 1;
      pt.velY = 0;
      pt.accelY = Math.random() * 0.01 - 0.19;
      pt.onEnterFrame = function()
      {
         this.velX += accelX;
         this.velY += this.accelY;
         this._x += this.velX;
         this._y += this.velY;
         if(this._y < -1000)
         {
            span--;
            this.removeMovieClip();
         }
      };
   }
   clear();
   lineAlpha = 20;
   lineWidth = lineStartWidth;
   lineStyle(lineWidth, lineColor, lineAlpha, false, "normal", "none");
   moveTo(0, 0);
   for(i = pointCount; i < pointCount + span - 1; i++)
   {
      curPt = this["pt" + i];
      nextPt = this["pt" + (i + 1)];
      midX = (curPt._x + nextPt._x) / 2;
      midY = (curPt._y + nextPt._y) / 2;
      curveTo(curPt._x, curPt._y, midX, midY);
      lineAlpha -= 1.1;
      lineWidth += 1;
      lineStyle(lineWidth, lineColor, lineAlpha, false, "normal", "none");
   }
};
