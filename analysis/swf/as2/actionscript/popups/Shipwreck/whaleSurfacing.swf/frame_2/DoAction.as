function endPopup()
{
   _root.camera.scene.sharedContent.completeStage();
}
function shootChars()
{
   char._alpha = char1._alpha = 100;
   char.vx = 6;
   char1.vx = 4;
   char.vy = -20;
   char1.vy = -25;
   char.onEnterFrame = char1.onEnterFrame = moveChar;
   char._xscale = char1._xscale *= -1;
   char.avatar.gotoAndPlay("spinning");
   char1.avatar.gotoAndPlay("falling");
}
function moveChar()
{
   this.vy += 1;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += 4;
}
function setSplashes()
{
   splashes.span = 50;
   splashes.onEnterFrame = makeSplashes;
}
function endSplashes()
{
   delete splashes.onEnterFrame;
}
function makeSplashes()
{
   if(this.span < 200)
   {
      this.span += 3;
   }
   this._x += 1.5;
   i = 1;
   while(i <= 4)
   {
      splash = this.attachMovie("Splash","splash" + this.getNextHighestDepth(),this.getNextHighestDepth());
      splash._x = Math.random() * this.span;
      splash._xscale = splash._yscale = Math.random() * 100 + 50;
      splash._rotation = Math.random() * 360;
      splash.vx = Math.random() * 4 - 2;
      splash.vy = Math.random() * 6 - 6;
      splash.onEnterFrame = moveSplash;
      i++;
   }
   if(frameNum == 3 && ship._rotation < 80)
   {
      splash = this.attachMovie("Splash","splash" + this.getNextHighestDepth(),this.getNextHighestDepth());
      shipRadians = 3.141592653589793 * ship._rotation / 180;
      curRadius = Math.random() * 250;
      splash._x = - this._x + ship._x - curRadius * Math.cos(shipRadians);
      splash._y = - this._y + ship._y + 30 - curRadius * Math.sin(shipRadians);
      splash._xscale = splash._yscale = Math.random() * 50 + 50;
      splash._rotation = Math.random() * 360;
      splash.vx = 0;
      splash.vy = 0;
      splash.onEnterFrame = moveSplash;
   }
}
function moveSplash()
{
   this.vy += 1.5;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > splashes._y + 10)
   {
      this.removeMovieClip();
   }
}
onEnterFrame = function()
{
   overlay._alpha -= 1;
   if(overlay._alpha <= 0)
   {
      delete onEnterFrame;
      whaleAnimation.play();
      setSplashes();
   }
};
