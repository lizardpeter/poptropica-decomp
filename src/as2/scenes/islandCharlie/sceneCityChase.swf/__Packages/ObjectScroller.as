class ObjectScroller extends MovieClip
{
   function ObjectScroller()
   {
      super();
   }
   function init(objList, sw) /*: 4 3 2 */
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
      var _loc3_ = undefined;
      for(var _loc4_ = this.objs.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = this.objs[_loc4_];
         if(_loc3_._x + 300 < -_root.camera._x)
         {
            _loc3_._x += this.scrollWidth;
         }
         else if(_loc3_._x - 200 > -_root.camera._x + this.scrollWidth)
         {
            _loc3_._x -= this.scrollWidth;
         }
      }
   }
}
