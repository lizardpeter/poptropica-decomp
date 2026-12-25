function animalMovement(clip, tSpeed) /*: 3 2 0 */
{
   speedFactor = 15;
   clip.startX = clip._x;
   clip.startY = clip._y;
   clip.t = Math.random() * 3;
   clip.moving = true;
   clip.leg1.startY = clip.leg1._y;
   clip.leg2.startY = clip.leg2._y;
   clip.leg3.startY = clip.leg3._y;
   clip.leg4.startY = clip.leg4._y;
   if(tSpeed == undefined)
   {
      clip.tSpeed = 0.02;
   }
   else
   {
      clip.tSpeed = tSpeed;
   }
   clip.onEnterFrame = function()
   {
      if(this.moving)
      {
         this.t += this.tSpeed;
      }
      this._x = this.startX + 100 * Math.cos(this.t);
      this.speed = 4 * Math.sin(this.t);
      this.dir = -Math.abs(this.speed) / this.speed;
      this._y = this.startY + this.speed * Math.sin((this.t + 3) * speedFactor * this.dir);
      this._rotation = (this._y - this.startY) / 4;
      this.leg1._rotation = this.speed * Math.sin((this.t + 0) * speedFactor * this.dir);
      this.leg2._rotation = this.speed * Math.sin((this.t + 1.5) * speedFactor * this.dir);
      this.leg3._rotation = this.speed * Math.sin((this.t + 2) * speedFactor * this.dir);
      this.leg4._rotation = this.speed * Math.sin((this.t + 3.5) * speedFactor * this.dir);
      this.leg1._y = this.leg1.startY + this.speed * Math.cos((this.t + 0) * speedFactor) / 2;
      this.leg2._y = this.leg2.startY + this.speed * Math.cos((this.t + 1.5) * speedFactor) / 2;
      this.leg3._y = this.leg3.startY + this.speed * Math.cos((this.t + 2) * speedFactor) / 2;
      this.leg4._y = this.leg4.startY + this.speed * Math.cos((this.t + 3.5) * speedFactor) / 2;
      if(Math.abs(this.speed) < 0.1)
      {
         this.moving = false;
      }
      if(Math.random() * 30 < 1)
      {
         this.moving = true;
      }
   };
}
function earTwitch()
{
}
leftLimit = 0;
rightLimit = 2800;
upLimit = 0;
downLimit = 970;
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, true, 16777215);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
var mgBitmap = new flash.display.BitmapData(rightLimit, downLimit, true, 16777215);
mg.attachBitmap(mgBitmap, mg.getNextHighestDepth());
mgBitmap.draw(mgVector);
mgVector._visible = false;
var fgBitmap = new flash.display.BitmapData(rightLimit, downLimit + 200, true, 16777215);
fg.attachBitmap(fgBitmap, fg.getNextHighestDepth());
fgBitmap.draw(fgVector);
fgVector._visible = false;
var ogBitmap = new flash.display.BitmapData(rightLimit, downLimit + 220, true, 16777215);
og.attachBitmap(ogBitmap, og.getNextHighestDepth());
ogBitmap.draw(ogVector);
ogVector._visible = false;
var og2Bitmap = new flash.display.BitmapData(rightLimit, downLimit + 270, true, 16777215);
og2.attachBitmap(og2Bitmap, og2.getNextHighestDepth());
og2Bitmap.draw(og2Vector);
og2Vector._visible = false;
velX = 0;
velY = 0;
og.depth = 0;
fg.depth = 10;
mg.depth = 20;
bg.depth = 30;
depth = 10;
og2X = og2._x;
og2Y = og2._y;
a1X = a1._x;
a1Y = a1._y;
ogX = og._x;
ogY = og._y;
a2X = a2._x;
a2Y = a2._y;
fgX = fg._x;
fgY = fg._y;
a3X = a3._x;
a3Y = a3._y;
mgX = mg._x;
mgY = mg._y;
bgX = bg._x;
bgY = bg._y;
viewing = false;
onRollOver = function()
{
   viewing = true;
};
onRollOut = function()
{
   viewing = false;
};
onEnterFrame = function()
{
   delX = _parent._parent.crosshairs._x - _parent._parent._xmouse;
   delY = _parent._parent.crosshairs._y - _parent._parent._ymouse;
   dist = Math.sqrt(delX * delX + delY * delY);
   if(dist > 50 && viewing)
   {
      velX += (delX / 10 - velX) / 4;
      velY += (delY / 10 - velY) / 4;
   }
   else
   {
      velX *= 0.8;
      velY *= 0.8;
   }
   if(fg._x + velX < 1150 && fg._x + velX > -1300)
   {
      og2._x = og2X += velX / 0.7;
      a1._x = a1X += velX / 0.75;
      og._x = ogX += velX / 0.8;
      a2._x = a2X += velX;
      fg._x = fgX += velX;
      a3._x = a3X += velX / 1.1;
      mg._x = mgX += velX / 1.2;
      bg._x = bgX += velX / 1.8;
   }
   if(fg._y + velY < 800 && fg._y + velY > -160)
   {
      og2._y = og2Y += velY / 0.7;
      a1._y = a1Y += velY / 0.75;
      og._y = ogY += velY / 0.8;
      a2._y = a2Y += velY;
      fg._y = fgY += velY;
      a3._y = a3Y += velY / 1.1;
      mg._y = mgY += velY / 1.2;
      bg._y = bgY += velY / 1.8;
   }
};
