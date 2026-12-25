function setFloats()
{
   i = 1;
   while(i <= 4)
   {
      float = this["float" + i];
      float.t = i;
      float.by = float._y;
      float.onEnterFrame = moveFloat;
      i++;
   }
}
function moveFloat()
{
   this.t += floatSpeed;
   this._y = this.by + 2 * Math.sin(this.t);
   this._rotation = 2 * Math.cos(this.t);
}
function setSplashes()
{
   splashes.span = splashes._width;
   splashes._xscale = 100;
   splashes.onEnterFrame = makeSplashes;
}
function makeSplashes()
{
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
function fadeOut()
{
   overlay._alpha = 0;
   overlay._visible = true;
   overlay.overlayText._visible = false;
   onEnterFrame = function()
   {
      overlay._alpha += 5;
      if(overlay._alpha > 100)
      {
         gotoAndStop("end");
         onEnterFrame = function()
         {
            overlay._alpha -= 5;
            if(overlay._alpha <= 0)
            {
               delete onEnterFrame;
               _root.camera.scene.finishCutScene();
               _root.closePopup();
            }
         };
      }
   };
}
function makeExplosion(px, py)
{
   i = 1;
   while(i <= 10)
   {
      smoke = explosions.attachMovie("Smoke","smoke" + explosions.getNextHighestDepth(),explosions.getNextHighestDepth());
      smoke.vx = Math.random() * 12 - 6;
      smoke.vy = Math.random() * 12 - 6;
      smoke._x = px + smoke.vx / 2;
      smoke._y = py + smoke.vy / 2;
      smoke._rotation = Math.random() * 360;
      smoke._xscale = smoke._yscale = Math.random() * 50 + 50;
      smoke._alpha = Math.random() * 50 + 50;
      smoke.onEnterFrame = moveSmoke;
      i++;
   }
}
function moveSmoke()
{
   this.vy += -0.5;
   this.vx *= 0.8;
   this.vy *= 0.8;
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 2;
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
stop();
onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
overlay._alpha = 0;
createEmptyMovieClip("explosions",getNextHighestDepth());
overlay.swapDepths(explosions);
frameNum = _root.camera.scene.sharedContent.stageNumber - 1;
overlay.overlayText.gotoAndStop(frameNum);
onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      onEnterFrame = function()
      {
         overlay._alpha += 2;
         if(overlay._alpha > 150)
         {
            frameNum = _root.camera.scene.sharedContent.stageNumber;
            gotoAndStop(frameNum);
            onEnterFrame = function()
            {
               setFloats();
               setSplashes();
               initSink();
               onEnterFrame = function()
               {
                  overlay._alpha -= 3;
                  if(overlay._alpha <= 0)
                  {
                     delete onEnterFrame;
                     overlay._visible = false;
                  }
               };
            };
         }
      };
   }
};
floatSpeed = 0.1;
