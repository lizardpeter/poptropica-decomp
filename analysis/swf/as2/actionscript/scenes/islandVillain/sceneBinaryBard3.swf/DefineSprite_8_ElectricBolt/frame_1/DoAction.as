function init()
{
   if(!this.boltRate)
   {
      this.boltRate = 1;
   }
   if(!this.boltSplits)
   {
      this.boltSplits = 8;
   }
   if(!this.boltTension)
   {
      this.boltTension = 10;
   }
   if(!this.boltThickness)
   {
      this.boltThickness = 1;
   }
   if(!this.boltColor)
   {
      this.boltColor = 12386303;
   }
   if(!this.boltFade)
   {
      this.boltFade = 20;
   }
   this.level = 0;
   this.avgX = 0;
   this.avgY = 0;
   this.dx = 0;
   this.dy = 0;
   this.perpBeta = 0;
   this.distance = 0;
   this.deviation = 0;
   this.bolts = new Array();
   this.boltPoints = new Array();
   this.tempArray = new Array();
   this.onEnterFrame = update;
}
function strike(sX, sY, eX, eY)
{
   r = 0;
   while(r < boltRate)
   {
      getBoltPoints({x:sX,y:sY},{x:eX,y:eY});
      drawBoltPoints();
      r++;
   }
}
function getBoltPoints(startPoint, endPoint)
{
   boltPoints.splice(0);
   boltPoints.push(startPoint);
   boltPoints.push(endPoint);
   i = 0;
   var _loc2_;
   var _loc3_;
   var _loc4_;
   var _loc5_;
   while(i < boltSplits)
   {
      tempArray.splice(0);
      j = 0;
      while(j < boltPoints.length - 1)
      {
         _loc2_ = boltPoints[j];
         _loc3_ = boltPoints[j + 1];
         dx = _loc3_.x - _loc2_.x;
         dy = _loc3_.y - _loc2_.y;
         _loc4_ = {x:(_loc3_.x + _loc2_.x) / 2,y:(_loc3_.y + _loc2_.y) / 2};
         perpBeta = Math.atan2(dy,dx) + 1.5707963267948966;
         distance = Math.sqrt(dx * dx + dy * dy);
         deviation = Math.random() * (distance / this.boltTension) - distance / (this.boltTension * 2);
         _loc5_ = {x:_loc4_.x + Math.cos(perpBeta) * deviation,y:_loc4_.y + Math.sin(perpBeta) * deviation};
         tempArray.push(_loc2_);
         tempArray.push(_loc5_);
         j++;
      }
      tempArray.push(endPoint);
      boltPoints.splice(0);
      j = 0;
      while(j < tempArray.length)
      {
         boltPoints.push(tempArray[j]);
         j++;
      }
      i++;
   }
   tempArray.splice(0);
}
function drawBoltPoints()
{
   level = (level + 1) % 1000;
   this.bolt = this.createEmptyMovieClip("bolt" + level,level);
   bolts.push(bolt);
   bolt.lineStyle(boltThickness + 2,boltColor,50);
   bolt.moveTo(boltPoints[0].x,boltPoints[0].y);
   i = 1;
   while(i < boltPoints.length)
   {
      bolt.lineTo(boltPoints[i].x,boltPoints[i].y);
      i++;
   }
   bolt.lineStyle(boltThickness,16777215);
   bolt.moveTo(boltPoints[0].x,boltPoints[0].y);
   i = 1;
   while(i < boltPoints.length)
   {
      bolt.lineTo(boltPoints[i].x,boltPoints[i].y);
      i++;
   }
}
function update()
{
   i = 0;
   while(i < bolts.length)
   {
      bolt = bolts[i];
      bolt._alpha -= boltFade;
      if(bolt._alpha < 0)
      {
         bolts.splice(i,1);
         bolt.removeMovieClip();
      }
      i++;
   }
}
init();
