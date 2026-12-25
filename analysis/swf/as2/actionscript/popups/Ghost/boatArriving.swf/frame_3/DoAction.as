meanwhile.onEnterFrame = function()
{
   this._alpha -= 5;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
      _root.takeClick._visible = false;
      _root.closePopup();
   }
};
