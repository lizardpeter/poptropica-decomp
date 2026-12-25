function grab()
{
   loupe.pile.details.grabbed = true;
   this._x += (_xmouse - this._x) / 4;
   this._y += (_ymouse - this._y) / 4;
   this._xscale = this._yscale += (200 - this._xscale) / 4;
   this.cover._rotation += (-160 - this.cover._rotation) / 8;
}
function replace()
{
   loupe.pile.details.grabbed = false;
   this._x += (this.startX - this._x) / 4;
   this._y += (this.startY - this._y) / 4;
   this._xscale = this._yscale += (100 - this._xscale) / 4;
   this.cover._rotation += (- this.cover._rotation) / 8;
}
function win()
{
   winBox._alpha = 0;
   winBox._visible = true;
   winBox.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   delete loupe.onPress;
   delete loupe.onRelease;
   delete loupe.onEnterFrame;
}
function closeGame()
{
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
loupe.startX = loupe._x;
loupe.startY = loupe._y;
zoom = 4;
loupe.pile._xscale = loupe.pile._yscale = zoom * 100;
pile.details._visible = false;
pile.onRollOver = _root.useArrow;
winBox._visible = false;
loupe.onPress = function()
{
   this.onEnterFrame = grab;
};
loupe.onRelease = function()
{
   this.onEnterFrame = replace;
};
btnClose.onRelease = function()
{
   closeGame();
};
btnClose.onRollOver = _root.useArrow;
loupe.pile.onEnterFrame = function()
{
   this._x = (- loupe._x) * zoom;
   this._y = (- loupe._y) * zoom;
};
