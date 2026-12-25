pointCount = 1000000;
accelY = 1;
accelX = 0;
span = 0;
wait = 0;
spaceWait = 0;
onEnterFrame = function()
{
   delY = _parent.bottle._y - this._y;
   spaceWait++;
   if(_parent.pouring)
   {
      wait++;
      if(wait > 4)
      {
         wait = 0;
         span++;
         pointCount--;
         pt = createEmptyMovieClip("pt" + pointCount,pointCount);
         pt.num = pointCount;
         pt.spaceWait = spaceWait;
         spaceWait = 0;
         pt.velX = (- Math.random()) * 1 - 1;
         pt.velY = 0;
         pt.accelY = Math.random() * 0.01 - 0.19;
         pt.onEnterFrame = function()
         {
            this.velX += accelX;
            this.velY += accelY;
            this._x += this.velX;
            this._y += this.velY;
            if(this._y > delY + 200)
            {
               span--;
               this.removeMovieClip();
            }
            else if(this._y > delY - _parent.bottle.liquid._y & !this.wasAdded)
            {
               this.wasAdded = true;
               _parent.bottle.liquid.addWave();
               _parent.addColor();
               if(_parent.bottle.targetY > -160)
               {
                  _parent.bottle.targetY -= 2;
               }
            }
         };
      }
   }
   clear();
   lineAlpha = 100;
   lineWidth = 3;
   curPt = this["pt" + pointCount];
   startX = curPt._x;
   startY = curPt._y;
   moveTo(startX,startY);
   i = pointCount;
   while(i < pointCount + span - 1)
   {
      curPt = this["pt" + i];
      nextPt = this["pt" + (i + 1)];
      lastPt = this["pt" + (i - 1)];
      midX = (curPt._x + nextPt._x) / 2;
      midY = (curPt._y + nextPt._y) / 2;
      lineWidth += 1;
      if(lastPt.spaceWait > 5 || curPt.spaceWait > 5)
      {
         lineAlpha = 0;
      }
      else
      {
         lineAlpha = 100;
      }
      lineStyle(lineWidth,_parent.dropColor,lineAlpha,false,"normal","round");
      curveTo(curPt._x,curPt._y,midX,midY);
      i++;
   }
};
