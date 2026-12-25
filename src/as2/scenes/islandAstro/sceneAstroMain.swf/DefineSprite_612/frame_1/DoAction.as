pointCount = 1000000;
accelY = -0.2;
accelX = -0.05;
span = 0;
wait = 0;
lineColor = 8774637;
ground = 1450 - this._y;
onEnterFrame = function()
{
   wait++;
   if(wait > 4 && !_parent.fountainOff)
   {
      wait = 0;
      span++;
      pointCount--;
      pt = createEmptyMovieClip("pt" + pointCount, pointCount);
      pt.num = pointCount;
      pt.velX = -Math.random() * 2 - 4;
      pt.velY = 1;
      pt.accelY = 1.5;
      pt.onEnterFrame = function()
      {
         this.velX += accelX;
         this.velY += this.accelY;
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > ground)
         {
            span--;
            this.removeMovieClip();
         }
      };
   }
   clear();
   lineAlpha = 100;
   lineWidth = 6;
   lineStyle(lineWidth, lineColor, lineAlpha, false, "normal", "none");
   if(!_parent.fountainOff)
   {
      moveTo(0, 0);
   }
   else
   {
      moveTo(this["pt" + pointCount]._x, this["pt" + pointCount]._y);
   }
   for(i = pointCount; i < pointCount + span - 1; i++)
   {
      curPt = this["pt" + i];
      nextPt = this["pt" + (i + 1)];
      midX = (curPt._x + nextPt._x) / 2;
      midY = (curPt._y + nextPt._y) / 2;
      curveTo(curPt._x, curPt._y, midX, midY);
      lineWidth += 1;
      lineStyle(lineWidth, lineColor, lineAlpha, false, "normal", "none");
   }
};
