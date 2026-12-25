class BallGun extends MovieClip
{
   var ballDepth;
   var cnt;
   var doneFunc;
   var firing;
   var gunLoc;
   var scene;
   var shootFunc;
   function BallGun()
   {
      super();
      this.stop();
      this.scene = this._parent;
      this.cnt = 0;
   }
   function init()
   {
      var _loc3_ = this.scene.sharedContent.overlayLayerMC;
      var _loc2_ = 20000;
      while(this.scene.getInstanceAtDepth(_loc2_ = _loc2_ + 1) != null)
      {
      }
      _loc3_.swapDepths(_loc2_);
      this.ballDepth = _loc2_ - 100;
   }
   function turnOn()
   {
      this.firing = true;
      this.gotoAndPlay("load");
   }
   function shootDone()
   {
      this.firing = false;
      this.gotoAndStop("off");
      this.doneFunc();
   }
   function doShoot()
   {
      while(this.scene.getInstanceAtDepth(--this.ballDepth) != null)
      {
      }
      var _loc2_ = this.scene.attachMovie("Ball","b" + this.cnt++,this.ballDepth);
      _loc2_._x = this._x + this.gunLoc._x;
      _loc2_._y = this._y + this.gunLoc._y - 2 + 4 * Math.random();
      _loc2_.vx = 28 + 4 * Math.random();
      _loc2_.vy = -6 + 2 * Math.random();
      _loc2_.omega = 0.3141592653589793 * Math.random();
      this.shootFunc(_loc2_);
   }
}
