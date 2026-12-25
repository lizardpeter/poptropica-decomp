function hitFall()
{
   hitFalling = true;
   hit._y = hitStart;
   hit.velY = 0;
   hit.onEnterFrame = function()
   {
      if(this.velY + gravity < 12)
      {
         this.velY += gravity;
      }
      this._y += this.velY;
      if(this._y > 390)
      {
         hitFalling = false;
         delete this.onEnterFrame;
      }
   };
}
function addSpark(xPos, yPos) /*: 4 3 2 */
{
   sparkDepth++;
   spark = createEmptyMovieClip("spark" + sparkDepth, sparkDepth);
   spark.attachBitmap(bitmapPixel, 1);
   spark._x = xPos;
   spark._y = yPos;
   spark._alpha = Math.random() * 50 + 50;
   spark.velX = Math.random() * 6 - 3;
   spark.velY = Math.random() * 6 - 3;
   spark.onEnterFrame = function()
   {
      if(this.velY < 15)
      {
         this.velY += gravity;
      }
      this._x += this.velX;
      this._y += this.velY;
      if(this._y > ground)
      {
         this.removeMovieClip();
      }
   };
}
id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -10;
hitSpeed = 15;
ground = 244;
moltenCount = 0;
sparkDepth = 100000;
gravity = 1.5;
pouring = false;
wait = 0;
maxWait1 = 45;
maxWait2 = 56;
hitStart = hit._y;
onEnterFrame = function()
{
   wait++;
   if(wait > maxWait2)
   {
      wait = 0;
      pouring = false;
   }
   else if(wait > maxWait1)
   {
      pouring = true;
      if(!hitFalling)
      {
         hitFall();
      }
   }
   if(pouring)
   {
      moltenCount++;
      molten = master.duplicateMovieClip("molten" + moltenCount, moltenCount);
      molten._x += Math.random() * 6 - 3;
      molten._y += Math.random() * 10 - 5;
      molten._rotation = Math.random() * 360;
      molten._xscale = molten._yscale = Math.random() * 50 + 50;
      molten.velY = 0;
      molten.onEnterFrame = function()
      {
         if(this._y < ground)
         {
            if(this.velY + gravity < 12)
            {
               this.velY += gravity;
            }
            this._y += this.velY;
         }
         else
         {
            this._x += _parent.conveyer.speed;
            if(this._x < -270 && smashing)
            {
               this.removeMovieClip();
            }
         }
      };
      addSpark(0, 0);
   }
};
var bitmapPixel = new flash.display.BitmapData(2, 2, false, 4294963994.0);
