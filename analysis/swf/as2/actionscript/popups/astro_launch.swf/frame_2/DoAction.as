function pan()
{
   delX = Math.round((stageWidth / 2 - this.scene.ship._x - this._x) / 4);
   delY = Math.round((stageHeight / 2 - this.scene.ship._y - this._y) / 4);
   panMag = Math.sqrt(delX * delX + delY * delY);
   if(panMag > panMax)
   {
      panRad = Math.atan(delY / delX);
      if(delX >= 0)
      {
         panRad += 3.141592653589793;
      }
      delX = (- panMax) * Math.cos(panRad);
      delY = (- panMax) * Math.sin(panRad);
   }
   if(delX > 0)
   {
      if(this._x + delX < this.scene.leftLimit)
      {
         this._x += delX + xOffset;
      }
      else
      {
         this._x = this.scene.leftLimit + xOffset;
      }
   }
   if(delX < 0)
   {
      if(this._x + delX > stageWidth - this.scene.rightLimit)
      {
         this._x += delX + xOffset;
      }
      else
      {
         this._x = stageWidth - this.scene.rightLimit + xOffset;
      }
   }
   if(delY > 0)
   {
      if(this._y + delY < this.scene.upLimit)
      {
         this._y += delY + yOffset;
      }
      else
      {
         this._y = this.scene.upLimit + yOffset;
      }
   }
   if(delY < 0)
   {
      if(this._y + delY > stageHeight - this.scene.downLimit)
      {
         this._y += delY + yOffset;
      }
      else
      {
         this._y = stageHeight - this.scene.downLimit + yOffset;
      }
   }
}
panMax = 50;
panRad = 0;
xOffset = 0;
yOffset = 0;
this._x = stageWidth / 2 - this.scene.Home._x;
this._y = stageHeight / 2 - this.scene.Home._y;
this.onEnterFrame = pan;
