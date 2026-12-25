nextDepth = 0;
for(i = 5; i <= 7; i++)
{
   curSheet = this["sheet" + i];
   curSheet.gotoAndStop(i - 4);
   curSheet.back = this["back" + i];
   curSheet.onPress = function()
   {
      nextDepth++;
      this.swapDepths(nextDepth);
      this.xOffset = this._xmouse;
      this.yOffset = this._ymouse;
      this.onEnterFrame = function()
      {
         this._x += (_xmouse - (this._x + this.xOffset)) / 4;
         this._y += (_ymouse - (this._y + this.yOffset)) / 4;
         this._rotation = (_xmouse - (this._x + this.xOffset)) / 4;
         this.back._x = this._x;
         this.back._y = this._y;
         this.back._rotation = this._rotation;
      };
   };
   curSheet.onRelease = curSheet.onReleaseOutside = function()
   {
      this.onEnterFrame = function()
      {
         this._rotation += -this._rotation / 4;
         this.back._rotation = this._rotation;
      };
   };
   checkedEvent = "gotClue" + i;
   if(!_root.camera.scene.char.avatar.checkEvent(checkedEvent))
   {
      curSheet._visible = false;
      curSheet.back._visible = false;
   }
}
