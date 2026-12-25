function waitWin()
{
   if(this._parent.cart._x > this._x + this._width)
   {
      delete this.onEnterFrame;
      this._parent.doWin();
   }
}
this.onEnterFrame = function()
{
   if(this._parent.cart._x > this._x + this._width / 2)
   {
      this._parent.gameOver = true;
      this.onEnterFrame = waitWin;
   }
};
