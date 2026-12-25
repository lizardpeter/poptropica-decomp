class PanMgr
{
   var autoPause;
   var autoRestore;
   var downLimit;
   var onPanArrive;
   var onPanEnd;
   var panChecker;
   var panClip;
   var rightLimit;
   var scene;
   var waitTime;
   static var MIN_DIST = 64;
   function PanMgr(curScene, checker)
   {
      this.scene = curScene;
      this.downLimit = this.scene.downLimit;
      this.rightLimit = this.scene.rightLimit;
      if(checker != null)
      {
         this.panChecker = checker;
      }
      else
      {
         this.panChecker = this.scene.createEmptyMovieClip("panChecker",this.scene.getNextHighestDepth());
         this.panChecker._visible = false;
      }
   }
   function waitPan(obj, timer, endFunc)
   {
      this.scene.panChar = this.panClip = obj;
      if(timer == null)
      {
         this.waitTime = 0;
      }
      else
      {
         this.waitTime = timer;
      }
      this.panChecker.onEnterFrame = mx.utils.Delegate.create(this,this.testPan);
      if(endFunc != null)
      {
         this.onPanEnd = endFunc;
      }
      if(this.autoPause == true)
      {
         _root.takeClick._visible = true;
         this.scene.char.airControl = false;
         this.scene.char.mouseFollow = false;
      }
   }
   function testPan()
   {
      var _loc4_ = _root.camera._x + this.panClip._x - 320;
      if(_loc4_ < 0)
      {
         if(_root.camera._x >= 0)
         {
            _loc4_ = 0;
         }
      }
      else if(- _root.camera._x + 640 >= this.rightLimit)
      {
         _loc4_ = 0;
      }
      var _loc3_ = _root.camera._y + this.panClip._y - 240;
      if(_loc3_ < 0)
      {
         if(_root.camera._y >= 0)
         {
            _loc3_ = 0;
         }
      }
      else if(- _root.camera._y + 480 >= this.downLimit)
      {
         _loc3_ = 0;
      }
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < MIN_DIST)
      {
         this.panChecker.onEnterFrame = mx.utils.Delegate.create(this,this.doWait);
         if(this.onPanArrive != null)
         {
            this.onPanArrive();
         }
      }
   }
   function doWait()
   {
      if(--this.waitTime > 0)
      {
         return undefined;
      }
      if(this.autoRestore == true)
      {
         this.panClip = this.scene.panChar = this.scene.char;
      }
      if(this.autoPause == true)
      {
         _root.takeClick._visible = true;
      }
      if(this.autoPause == true)
      {
         _root.takeClick._visible = false;
      }
      delete this.panChecker.onEnterFrame;
      if(this.onPanEnd != null)
      {
         this.onPanEnd();
      }
   }
   function setWaitTime(t)
   {
      this.waitTime = t;
   }
   function cancelPan()
   {
      delete this.panChecker.onEnterFrame;
      if(this.autoPause == true)
      {
         _root.takeClick._visible = false;
      }
      if(this.autoRestore == true)
      {
         this.panClip = this.scene.panChar = this.scene.char;
      }
   }
}
