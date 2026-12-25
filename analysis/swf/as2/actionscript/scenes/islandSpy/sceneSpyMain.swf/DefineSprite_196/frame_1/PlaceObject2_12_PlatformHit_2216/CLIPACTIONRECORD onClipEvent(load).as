onClipEvent(load){
   visClip = _parent.fp1;
   startY = this._y;
   onEnterFrame = function()
   {
      if(_parent.pausedGame == false)
      {
         if(_parent.char.currentHit == this)
         {
            this._y = visClip._y += (startY + 20 - this._y) / 4;
            _parent.spray();
         }
         else
         {
            this._y = visClip._y += (startY - this._y) / 8;
         }
      }
   };
}
