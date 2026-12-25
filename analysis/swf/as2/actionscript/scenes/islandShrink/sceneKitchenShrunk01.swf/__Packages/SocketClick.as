class SocketClick extends Entity
{
   var _alpha;
   var _visible;
   var _x;
   var _y;
   var hittable;
   var onRelease;
   var onRollOver;
   function SocketClick()
   {
      super();
      this._alpha = 0;
   }
   function init()
   {
      super.init();
      this.hittable = false;
      this.onRollOver = _root.useArrow;
      this.onRelease = this.doClick;
   }
   function doClick()
   {
      this.hittable = true;
      Entity.Char.clickClipTarget(this);
   }
   function doHit(char)
   {
      if(char.targetClip != this)
      {
         this.hittable = false;
         return false;
      }
      var _loc3_ = char._x - this._x;
      if(Math.abs(_loc3_) > 40)
      {
         return false;
      }
      var _loc4_ = char._y - this._y;
      if(Math.abs(_loc4_) > 10)
      {
         return false;
      }
      if(Entity.CurScene.plug.isHeld == true)
      {
         this.doPlug();
         return false;
      }
      if(_loc3_ > 0)
      {
         char.hitChar(-10,-10,10,"shock");
      }
      else
      {
         char.hitChar(-10,-10,-10,"shock");
      }
      return false;
   }
   function doPlug()
   {
      this.hittable = false;
      delete this.onRollOver;
      delete this.onRelease;
      this._visible = false;
      var _loc2_ = Entity.CurScene.plug;
      _loc2_._x = this._x;
      _loc2_._y = this._y - 80;
      _loc2_.doPlug();
   }
}
