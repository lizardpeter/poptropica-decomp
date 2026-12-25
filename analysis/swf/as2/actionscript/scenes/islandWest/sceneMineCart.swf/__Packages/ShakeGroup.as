class ShakeGroup extends TrackGroup
{
   var _parent;
   var onEnterFrame;
   var t = 0;
   function ShakeGroup()
   {
      super();
   }
   function onEnterCart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function onExitCart()
   {
      delete this.onEnterFrame;
   }
   function doUpdate()
   {
      if(this.t++ % 16 == 0)
      {
         this._parent.makeRock();
      }
      this._parent._x += -4 + 8 * Math.random();
      this._parent._y += -4 + 8 * Math.random();
   }
}
