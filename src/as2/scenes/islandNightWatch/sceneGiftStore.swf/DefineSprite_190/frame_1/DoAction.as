function fart()
{
   trace("fart!");
   gasMC.onEnterFrame = addDrop;
   whoopieMC.cushamation.gotoAndPlay(3);
   fartAnimation._visible = true;
   fartAnimation.gotoAndPlay(2);
   setTimeout(stopGas, 500);
}
function reachedWhoopzie()
{
   trace("reachedWhoopzie!");
   if(!_parent.gScene.bWhoopzieAwarded && !_parent.gScene.bWhoopzieUsed)
   {
      _root.pickedItem = 732;
      _root.popup("getcard.swf");
      _root.char.avatar.getItem(732);
      _parent.gScene.bWhoopzieAwarded = true;
   }
}
function stopGas()
{
   trace("stopGas");
   gasMC.onEnterFrame = null;
}
function addDrop()
{
   drop = this.attachMovie("Drop", "drop" + this.getNextHighestDepth(), this.getNextHighestDepth());
   drop._x = Math.random() * 5;
   drop._y = Math.random() * 4 - 2;
   drop._xscale = drop._yscale = 20;
   drop._rotation = Math.random() * 360;
   drop.vx = 5 + Math.random() * 5;
   drop.vy = Math.random() * drop.vx / 4 - drop.vx / 8;
   drop.onEnterFrame = moveDrop;
}
function moveDrop()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale += 4;
   this._alpha += -8;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
