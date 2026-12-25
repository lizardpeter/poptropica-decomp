function explode()
{
   if(wait > 1)
   {
      char._x -= 50;
      char._y -= 5;
      char.avatar._rotation += 6;
   }
   door._xscale += (100 - door._xscale) / 2;
   if(foomLines.lineSize._xscale < 590)
   {
      foomLines.lineSize._xscale += 100;
   }
   i = 1;
   while(i <= 2)
   {
      p = junk.attachMovie("Piece","p" + junk.getNextHighestDepth(),junk.getNextHighestDepth());
      p._y = Math.random() * 300 - 150;
      p._rotation = Math.random() * 360;
      p._xscale = p._yscale = Math.random() * 50 + 50;
      p.velX = Math.random() * 50 - 80;
      p.velY = Math.random() * 10 - 10;
      p.onEnterFrame = function()
      {
         this.velY += 1.5;
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > ground)
         {
            delete this.onEnterFrame;
         }
         if(this._x < -600)
         {
            this.removeMovieClip();
         }
      };
      i++;
   }
   wait++;
   if(wait > 50)
   {
      onEnterFrame = function()
      {
         foomLines._alpha = foom._alpha -= 10;
         door._xscale += (- door._xscale) / 4;
         if(door._xscale < 1)
         {
            _root.camera.scene.openLocker();
            closeGame();
         }
      };
   }
}
function showSound(shakeAmount)
{
   snd = foom;
   snd._xscale = snd._yscale = 0;
   snd.scaleSpeed = 25;
   snd.scaleAccel = 0;
   snd.wait = 0;
   if(shakeAmount > 0)
   {
      snd.shakeAmount = shakeAmount;
      snd.shake = true;
      snd.t = 0;
   }
   snd.onEnterFrame = function()
   {
      this.scaleAccel = (100 - this._xscale) / 5;
      this.scaleSpeed += this.scaleAccel;
      this.scaleSpeed *= 0.8;
      this._xscale = this._yscale += this.scaleSpeed;
      if(this.shake)
      {
         this.t += 0.8;
         this._rotation = this.shakeAmount * Math.sin(this.t);
      }
   };
}
stop();
char._alpha = 100;
char.avatar.gotoAndPlay("stand");
ground = 200;
wait = 0;
door._xscale = 0;
foom._visible = false;
t = 0;
mag = 0;
wait = 0;
lockerBase.onEnterFrame = function()
{
   t += 2;
   if(mag < 1)
   {
      mag += 0.05;
   }
   this._rotation = mag * Math.sin(t);
   wait++;
   if(wait > 40)
   {
      wait = 0;
      this._rotation = 0;
      delete this.onEnterFrame;
      onEnterFrame = explode;
      foomLines.init();
      showSound(3);
      foom._visible = true;
      char.avatar.gotoAndPlay("hurt");
   }
};
