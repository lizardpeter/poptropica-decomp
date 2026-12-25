class PanControl
{
   var curFunc;
   var downLimit;
   var onPanArrive;
   var onPanEnd;
   var panChecker;
   var panClip;
   var rightLimit;
   var scene;
   static var MIN_DIST = 128;
   var waitTime = 31;
   function PanControl(curScene)
   {
      this.scene = curScene;
      this.downLimit = this.scene.downLimit;
      this.rightLimit = this.scene.rightLimit;
   }
   function waitPan(obj, timer, enterFrameObj)
   {
      var me = this;
      this.curFunc = this.testPan;
      this.scene.panChar = this.panClip = obj;
      this.waitTime = timer;
      this.panChecker = enterFrameObj;
      enterFrameObj.onEnterFrame = function()
      {
         me.curFunc();
      };
      _root.takeClick._visible = true;
   }
   function testPan()
   {
      var _loc4_ = 0;
      var _loc3_ = 0;
      if(_root.camera._x < 0 && - _root.camera._x + 640 < this.rightLimit)
      {
         _loc4_ = _root.camera._x + this.panClip._x - 320;
      }
      if(_root.camera._y < 0 && - _root.camera._y + 480 < this.downLimit)
      {
         _loc3_ = _root.camera._y + this.panClip._y - 240;
      }
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < MIN_DIST)
      {
         if(this.onPanArrive != null)
         {
            this.onPanArrive();
            this.onPanArrive = null;
         }
         this.curFunc = this.doWait;
      }
   }
   function doWait()
   {
      if(--this.waitTime > 0)
      {
         return undefined;
      }
      this.panClip = this.scene.panChar = this.scene.char;
      if(this.onPanEnd != null)
      {
         this.curFunc = this.testChar;
      }
      else
      {
         _root.takeClick._visible = false;
         delete this.panChecker.onEnterFrame;
         this.panClip = this.panChecker = null;
      }
   }
   function testChar()
   {
      var _loc4_ = 0;
      var _loc3_ = 0;
      if(_root.camera._x < 0 && - _root.camera._x + 640 < this.rightLimit)
      {
         _loc4_ = _root.camera._x + this.panClip._x - 320;
      }
      if(_root.camera._y < 0 && - _root.camera._y + 480 < this.downLimit)
      {
         _loc3_ = _root.camera._y + this.panClip._y - 240;
      }
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < MIN_DIST)
      {
         _root.takeClick._visible = false;
         delete this.panChecker.onEnterFrame;
         this.panClip = this.panChecker = null;
         this.onPanEnd();
         delete this.onPanEnd;
      }
   }
}
