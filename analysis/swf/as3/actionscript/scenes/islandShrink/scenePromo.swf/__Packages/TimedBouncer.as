class TimedBouncer extends Bouncer
{
   var mAngles;
   var mAsset;
   var mTimer;
   var TIME = 1000;
   var mCurrentPosition = 0;
   function TimedBouncer(asset, power)
   {
      super(asset,power);
      this.mAngles = new Array(asset._rotation,asset._rotation + 90,asset._rotation + 180,asset._rotation + 270);
      this.start();
   }
   function setAngles(angles)
   {
      this.mCurrentPosition = 0;
      this.mAngles = angles;
   }
   function start()
   {
      this.mTimer = _global.setInterval(Delegate.create(this,this.changePosition),this.TIME);
   }
   function end()
   {
      _global.clearInterval(this.mTimer);
   }
   function changePosition()
   {
      var _loc3_ = this.mAngles[this.mCurrentPosition];
      this.mAsset._rotation = _loc3_;
      if(this.mCurrentPosition < this.mAngles.length - 1)
      {
         this.mCurrentPosition = this.mCurrentPosition + 1;
      }
      else
      {
         this.mCurrentPosition = 0;
      }
      super.syncWithAsset();
   }
}
