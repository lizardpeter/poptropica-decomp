class PanControl
{
   var callObj;
   var downLimit;
   var onPanArrive;
   var panChecker;
   var panClip;
   var rightLimit;
   var scene;
   static var MIN_DIST = 64;
   function PanControl(curScene)
   {
      this.scene = curScene;
      this.downLimit = this.scene.downLimit;
      this.rightLimit = this.scene.rightLimit;
   }
   function waitPan(obj, enterFrameObj, arriveFunc)
   {
      this.scene.panChar = this.panClip = obj;
      this.panChecker = enterFrameObj;
      this.onPanArrive = arriveFunc;
      var me = this;
      enterFrameObj.onEnterFrame = function()
      {
         me.testPan();
      };
      _root.takeClick._visible = true;
   }
   function testPan()
   {
      var _loc4_ = 0;
      var _loc3_ = 0;
      if(_root.camera._x < -1 && - _root.camera._x + 640 < this.rightLimit)
      {
         _loc4_ = _root.camera._x + this.panClip._x - 320;
      }
      if(_root.camera._y < -1 && - _root.camera._y + 480 < this.downLimit)
      {
         _loc3_ = _root.camera._y + this.panClip._y - 240;
      }
      var _loc5_;
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < MIN_DIST)
      {
         delete this.panChecker.onEnterFrame;
         this.panClip = this.panChecker = null;
         _root.takeClick._visible = false;
         if(this.onPanArrive != null)
         {
            _loc5_ = this.onPanArrive;
            this.onPanArrive = null;
            if(this.callObj != null)
            {
               _loc5_.call(this.callObj);
            }
            else
            {
               _loc5_();
            }
         }
      }
   }
}
