function shootFlames()
{
   i = 1;
   while(i <= 10)
   {
      flame = flames.attachMovie("RabbotFlame","flame" + flames.getNextHighestDepth(),flames.getNextHighestDepth());
      flame._x = 320 + Math.random() * 20 - 10;
      flame._y = rabbot._y + 300 + Math.random() * 20 - 10;
      flame.velY = Math.random() * 5 + 20;
      flame._rotation = Math.random() * 360;
      flame._xscale = flame._yscale = Math.random() * 40 + 50;
      flame.onEnterFrame = function()
      {
         this._y += this.velY;
         this._alpha -= 10;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
         else if(this._y > ground)
         {
            this.gotoAndPlay("smoke");
            this.velX = (this._x - 320) / 2;
            this.onEnterFrame = function()
            {
               this._x += this.velX;
               this._xscale = this._yscale += 5;
               this._alpha -= 5;
               if(this._alpha <= 0)
               {
                  this.removeMovieClip();
               }
            };
         }
      };
      i++;
   }
}
stop();
var rabbotBitmap = new flash.display.BitmapData(rabbotVector._width,rabbotVector._height,true,16777215);
rabbot.attachBitmap(rabbotBitmap,1);
rabbotBitmap.draw(rabbotVector);
rabbotVector._visible = false;
ground = 416;
black.onRollOver = function()
{
};
opening._xscale = 0;
opening.onEnterFrame = function()
{
   this._xscale += 2;
   if(this._xscale >= 120)
   {
      delete this.onEnterFrame;
      velY = 0;
      accelY = -0.1;
      startX = rabbot._x;
      rabbot.canMove = true;
      rabbot.onEnterFrame = function()
      {
         shootFlames();
         velY += accelY;
         this._y += velY;
         if(canMove)
         {
            this._x = startX + 2;
            canMove = false;
         }
         else
         {
            this._x = startX;
            canMove = true;
         }
         if(this._y < -700)
         {
            delete this.onEnterFrame;
            _parent.game.play();
            _parent.nextFrame();
         }
      };
   }
};
