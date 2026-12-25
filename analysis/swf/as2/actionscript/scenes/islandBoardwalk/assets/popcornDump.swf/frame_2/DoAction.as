function startSeagulls()
{
   wait = 0;
   cornNum = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 10)
      {
         wait = 0;
         cornNum++;
         addSeagull(popDump["corn" + cornNum]);
         if(cornNum >= 7)
         {
            delete onEnterFrame;
         }
      }
   };
}
function removePopcorn(seagullClip)
{
   seagullClip.popcorn._visible = false;
}
function addSeagull(popcornClip)
{
   seagullNum++;
   seagull = attachMovie("Seagull","seagull" + seagullNum,seagullNum);
   seagull.num = seagullNum;
   seagull.popcorn = popcornClip;
   seagull.dir = curDir;
   curDir *= -1;
   seagull._xscale = seagull.dir * 100;
   seagull._x = (- seagull.dir) * 700;
   seagull._y = -250;
   seagull.vx = seagull.dir * 10;
   seagull.vy = 0;
   seagull.ay = 0;
   seagull.onEnterFrame = moveSeagull;
}
function moveSeagull()
{
   this.vy += this.ay;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   if(this.gotPopcorn)
   {
      this.ay = -1;
   }
   else if(Math.abs(this.popcorn._x - this._x) < 250)
   {
      if(!this.startedDive)
      {
         this.startedDive = true;
         this.gotoAndPlay("dive");
      }
      this.ay = (- this._y) / 20;
      if(this.ay > 2)
      {
         this.ay = 2;
      }
      if(this._y > 20)
      {
         this.vy = 0;
         this.gotPopcorn = true;
         this.gotoAndPlay("grab");
      }
   }
   if(this._y < -480)
   {
      delete this.onEnterFrame;
      if(this.num >= 7)
      {
         char.action("place");
         scene.placeFunction = function()
         {
            delete scene.placeFunction;
            _root.takeClick._visible = false;
            _visible = false;
         };
      }
      this.removeMovieClip();
   }
}
curDir = 1;
seagullNum = 0;
