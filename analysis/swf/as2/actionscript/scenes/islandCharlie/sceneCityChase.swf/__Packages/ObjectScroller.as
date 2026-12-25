class ObjectScroller extends MovieClip
{
   var objs;
   var onEnterFrame;
   var scrollWidth;
   function ObjectScroller()
   {
      super();
   }
   function init(objList, sw)
   {
      this.objs = objList;
      this.scrollWidth = sw;
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      var _loc3_;
      var _loc4_ = this.objs.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.objs[_loc4_];
         if(_loc3_._x + 300 < - _root.camera._x)
         {
            _loc3_._x += this.scrollWidth;
         }
         else if(_loc3_._x - 200 > - _root.camera._x + this.scrollWidth)
         {
            _loc3_._x -= this.scrollWidth;
         }
         _loc4_ = _loc4_ - 1;
      }
   }
}
