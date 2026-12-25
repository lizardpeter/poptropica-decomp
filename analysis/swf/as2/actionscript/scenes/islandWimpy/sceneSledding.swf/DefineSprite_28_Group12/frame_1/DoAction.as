function initGroup()
{
   this._parent.takeControl();
   _root.takeClick._visible = true;
   endTrack.isTrack = false;
   this.onEnterFrame = function()
   {
      if(sled._x > this._x + winPoint._x)
      {
         delete this.onEnterFrame;
         this._parent.doWin();
      }
   };
}
var sled = this._parent.sled;
this.onEnterFrame = function()
{
   if(sled._x > this._x)
   {
      sled.char.avatar.completeEvent("wimpy_wonSled");
      initGroup();
   }
};
