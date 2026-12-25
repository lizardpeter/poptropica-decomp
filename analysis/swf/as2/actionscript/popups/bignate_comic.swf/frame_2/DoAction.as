count = 100;
bottomShadDepth = 0;
bottomPieceDepth = 50;
numComplete = 0;
if(!_root.camera.scene.char.avatar.checkEvent("completedComic"))
{
   i = 2;
   while(i <= 9)
   {
      p = this["p" + i];
      p.startX = p._x;
      p.startY = p._y;
      p._x = Math.random() * 400 + 20;
      p._y = Math.random() * 100 + 200;
      count++;
      shad = attachMovie("Shad","shad" + count,count);
      p.shad = shad;
      shad._x = p._x - 5;
      shad._y = p._y + 5;
      shad._width = p._width;
      shad._height = p._height;
      count++;
      p.swapDepths(count);
      p.onRollOver = _root.useArrow;
      p.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
      p.onPress = function()
      {
         this.shad.swapDepths(getNextHighestDepth());
         this.swapDepths(getNextHighestDepth());
         this.offsetX = this._x - _xmouse;
         this.offsetY = this._y - _ymouse;
         this.onEnterFrame = function()
         {
            this._x = _xmouse + this.offsetX;
            this._y = _ymouse + this.offsetY;
            this.shad._x = this._x - 5;
            this.shad._y = this._y + 5;
         };
      };
      p.onRelease = p.onReleaseOutside = function()
      {
         if(Math.abs(this._x - this.startX) < 10 && Math.abs(this._y - this.startY) < 10)
         {
            this._x = this.startX;
            this._y = this.startY;
            bottomShadDepth++;
            this.shad.swapDepths(bottomShadDepth);
            bottomPieceDepth++;
            this.swapDepths(bottomPieceDepth);
            delete this.onRelease;
            delete this.onReleaseOutside;
            delete this.onPress;
            delete this.onRollOver;
            delete this.onRollOut;
            _root.pointer.gotoAndStop("arrow");
            numComplete++;
            if(numComplete >= 8)
            {
               _root.camera.scene.char.avatar.completeEvent("completedComic");
            }
         }
         delete this.onEnterFrame;
      };
      i++;
   }
   i = 2;
   while(i <= 9)
   {
      eventName = "gotComic" + i;
      if(!_root.camera.scene.char.avatar.checkEvent(eventName))
      {
         this["p" + i]._visible = false;
         this["p" + i].shad._visible = false;
      }
      i++;
   }
}
