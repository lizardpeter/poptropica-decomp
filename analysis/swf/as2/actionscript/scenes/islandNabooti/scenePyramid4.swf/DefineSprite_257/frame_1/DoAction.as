pointCount = 1000000;
accelY = 1;
accelX = 0;
span = 0;
wait = 0;
lineColor = 14603406;
outlineColor = 6709569;
onEnterFrame = function()
{
   if(_parent.filling)
   {
      wait++;
      if(wait > 4)
      {
         wait = 0;
         span++;
         pointCount--;
         pt = createEmptyMovieClip("pt" + pointCount,pointCount);
         pt.num = pointCount;
         pt.velX = Math.random() * 2 + 3;
         pt.velY = 0;
         pt.accelY = Math.random() * 0.01 - 0.19;
         pt.onEnterFrame = function()
         {
            this.velX += accelX;
            this.velY += accelY;
            this._x += this.velX;
            this._y += this.velY;
            if(this._y > 600)
            {
               span--;
               this.removeMovieClip();
            }
         };
      }
      clear();
      lineAlpha = 100;
      lineWidth = 22;
      lineStyle(lineWidth,outlineColor,lineAlpha,false,"normal","round");
      moveTo(0,0);
      i = pointCount;
      while(i < pointCount + span - 1)
      {
         curPt = this["pt" + i];
         nextPt = this["pt" + (i + 1)];
         midX = (curPt._x + nextPt._x) / 2;
         midY = (curPt._y + nextPt._y) / 2;
         curveTo(curPt._x,curPt._y,midX,midY);
         lineWidth += 4;
         lineStyle(lineWidth,outlineColor,lineAlpha,false,"normal","round");
         i++;
      }
      lineWidth = 18;
      lineStyle(lineWidth,lineColor,lineAlpha,false,"normal","round");
      moveTo(0,0);
      i = pointCount;
      while(i < pointCount + span - 1)
      {
         curPt = this["pt" + i];
         nextPt = this["pt" + (i + 1)];
         midX = (curPt._x + nextPt._x) / 2;
         midY = (curPt._y + nextPt._y) / 2;
         curveTo(curPt._x,curPt._y,midX,midY);
         lineWidth += 4;
         lineStyle(lineWidth,lineColor,lineAlpha,false,"normal","round");
         i++;
      }
   }
   else
   {
      clear();
   }
};
