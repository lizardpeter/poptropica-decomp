class PanMgr
{
   var autoPause;
   var autoRestore;
   var downLimit;
   var endTime;
   var onPanArrive;
   var onPanEnd;
   var panChecker;
   var panClip;
   var rightLimit;
   var saveSpeed;
   var scene;
   var startTime;
   static var MIN_DIST = 64;
   var panSpeed = 30;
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
   function waitPan(obj, timer, endFunc, beginTime)
   {
      this.panClip = obj;
      if(beginTime != null)
      {
         this.startTime = beginTime;
         this.panChecker.onEnterFrame = mx.utils.Delegate.create(this,this.waitStart);
      }
      else
      {
         this.scene.panChar = obj;
         this.panChecker.onEnterFrame = mx.utils.Delegate.create(this,this.testPan);
      }
      if(timer == null)
      {
         this.endTime = 0;
      }
      else
      {
         this.endTime = timer;
      }
      this.saveSpeed = _root.panMax;
      _root.panMax = this.panSpeed;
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
   function waitStart()
   {
      if(this.startTime-- <= 0)
      {
         this.scene.panChar = this.panClip;
         delete this.panChecker.onEnterFrame;
         this.panChecker.onEnterFrame = mx.utils.Delegate.create(this,this.testPan);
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
      var _loc3_ = _root.camera._y + (this.panClip._y - 60) - 240;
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
      var _loc5_;
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < MIN_DIST)
      {
         this.panChecker.onEnterFrame = mx.utils.Delegate.create(this,this.doWait);
         if(this.onPanArrive != null)
         {
            _loc5_ = this.onPanArrive;
            delete this.onPanArrive;
            _loc5_();
         }
      }
   }
   function doWait()
   {
      if(--this.endTime > 0)
      {
         return undefined;
      }
      if(this.autoRestore == true)
      {
         this.panClip = this.scene.panChar = this.scene.char;
      }
      if(this.autoPause == true)
      {
         _root.takeClick._visible = false;
      }
      _root.panMax = this.saveSpeed;
      delete this.panChecker.onEnterFrame;
      var _loc3_;
      if(this.onPanEnd != null)
      {
         _loc3_ = this.onPanEnd;
         delete this.onPanEnd;
         _loc3_();
      }
   }
   function setEndTime(t)
   {
      this.endTime = t;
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
      _root.panMax = this.saveSpeed;
   }
}
