class topDown.Panner
{
   var MOUSE_PAN = 1;
   var CLIP_PAN = 2;
   var TARGET_PAN = 3;
   function Panner(cam, panW, panH) /*: 5 3 4 2 */
   {
      this.camera = cam;
      this.panWidth = panW;
      this.panHeight = panH;
   }
   function panToClip(mc)
   {
      this.panClip = mc;
      this.update = this.doClip;
      this.panMode = this.CLIP_PAN;
   }
   function setPan(x, y) /*: 5 4 3 */
   {
      var _loc2_ = 320 - x;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 640 - this.panWidth)
      {
         _loc2_ = 640 - this.panWidth;
      }
      this.camera._x = _loc2_;
      _loc2_ = 240 - y;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 480 - this.panHeight)
      {
         _loc2_ = 480 - this.panHeight;
      }
      this.camera._y = _loc2_;
   }
   function panToMouse()
   {
      this.update = this.doMouse;
      this.panMode = this.MOUSE_PAN;
   }
   function panToTarget(tx, ty)
   {
      this.update = this.doTarget;
      this.panMode = this.TARGET_PAN;
   }
   function doClip()
   {
      var _loc2_ = 320 - this.panClip.x;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 640 - this.panWidth)
      {
         _loc2_ = 640 - this.panWidth;
      }
      this.camera._x += (_loc2_ - this.camera._x) / 4;
      _loc2_ = 240 - this.panClip.y;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 480 - this.panHeight)
      {
         _loc2_ = 480 - this.panHeight;
      }
      this.camera._y += (_loc2_ - this.camera._y) / 4;
   }
   function doMouse()
   {
      var _loc2_ = 320 - this.camera._xmouse;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 640 - this.panWidth)
      {
         _loc2_ = 640 - this.panWidth;
      }
      this.camera._x += (_loc2_ - this.camera._x) / 4;
      _loc2_ = 240 - this.camera._ymouse;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 480 - this.panHeight)
      {
         _loc2_ = 480 - this.panHeight;
      }
      this.camera._y += (_loc2_ - this.camera._y) / 4;
   }
   function doTarget()
   {
      var _loc2_ = 320 - this.targetX;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 640 - this.panWidth)
      {
         _loc2_ = 640 - this.panWidth;
      }
      this.camera._x += (_loc2_ - this.camera._x) / 4;
      _loc2_ = 240 - this.targetY;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 480 - this.panHeight)
      {
         _loc2_ = 480 - this.panHeight;
      }
      this.camera._y += (_loc2_ - this.camera._y) / 4;
   }
   function setPanClip(mc)
   {
      this.panClip = mc;
   }
   function getPanClip()
   {
      return this.panClip;
   }
   function getCamera()
   {
      return this.camera;
   }
   function getBounds() /*: 4 */
   {
      return {width: this.panWidth, height: this.panHeight};
   }
   function setTarget(tx, ty) /*: 4 3 2 */
   {
      this.targetX = tx;
      this.targetY = ty;
   }
   function getTarget() /*: 4 */
   {
      return {x: this.targetX, y: this.targetY};
   }
}
