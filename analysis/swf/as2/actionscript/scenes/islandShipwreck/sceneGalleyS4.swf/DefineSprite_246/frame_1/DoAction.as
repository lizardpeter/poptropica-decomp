function shipExitClick()
{
   this._parent.char.clickClipTarget(this);
   this.onEnterFrame = testShipExit;
}
function testShipExit()
{
   var _loc2_ = this._parent.char;
   if(_loc2_.targetClip != this)
   {
      delete this.onEnterFrame;
      return undefined;
   }
   var _loc4_ = _loc2_._x - this._x;
   var _loc3_ = _loc2_._y - 50 - this._y;
   if(Math.abs(_loc4_) < this._width / 2 && Math.abs(_loc3_) < this._height / 2)
   {
      delete this.onEnterFrame;
      _loc2_.exitRoom(this);
   }
}
this.onRelease = shipExitClick;
this.onRollOver = _root.exitClickRollOver;
