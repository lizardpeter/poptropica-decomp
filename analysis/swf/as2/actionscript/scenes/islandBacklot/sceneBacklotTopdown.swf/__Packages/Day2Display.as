class Day2Display extends MovieClip
{
   var bars;
   var fldTime;
   var onEnterFrame;
   var onLifeOut;
   var onTimeOut;
   var timeLeft;
   var curLife = 100;
   var maxLife = 100;
   var lastHit = 0;
   function Day2Display()
   {
      super();
   }
   function init(secsTotal)
   {
      this.timeLeft = secsTotal * 31;
      var _loc3_ = Math.floor(secsTotal / 60);
      var _loc2_ = secsTotal % 60;
      if(_loc2_ < 10)
      {
         this.fldTime.text = _loc3_ + ":0" + _loc2_;
      }
      else
      {
         this.fldTime.text = _loc3_ + ":" + _loc2_;
      }
      this.initBars();
   }
   function doStart(secsTotal)
   {
      this.onEnterFrame = this.update;
   }
   function waitTime(t, f)
   {
      this.timeLeft = t;
      this.onTimeOut = f;
      this.onEnterFrame = this.wait;
   }
   function wait()
   {
      if(this.timeLeft-- <= 0)
      {
         delete this.onEnterFrame;
         this.onTimeOut();
      }
   }
   function update()
   {
      this.timeLeft--;
      this.lastHit++;
      var _loc2_ = Math.floor(this.timeLeft / 31);
      var _loc3_ = Math.floor(_loc2_ / 60);
      _loc2_ %= 60;
      if(_loc2_ < 10)
      {
         this.fldTime.text = _loc3_ + ":0" + _loc2_;
      }
      else
      {
         this.fldTime.text = _loc3_ + ":" + _loc2_;
      }
      if(this.timeLeft <= 0)
      {
         delete this.onEnterFrame;
         this.onTimeOut();
      }
   }
   function doDamage(dmg)
   {
      if(this.lastHit < 31)
      {
         return undefined;
      }
      this.lastHit = 0;
      this.curLife -= dmg;
      if(this.curLife < 0)
      {
         this.curLife = 0;
         this.onLifeOut();
      }
      var _loc3_ = Math.ceil(this.bars.length * (this.curLife / this.maxLife));
      var _loc2_ = this.bars.length - 1;
      while(_loc2_ >= _loc3_)
      {
         this.bars[_loc2_].gotoAndStop(2);
         _loc2_ = _loc2_ - 1;
      }
   }
   function initBars()
   {
      var _loc3_ = 0;
      var _loc2_ = this["bar" + _loc3_];
      this.bars = [];
      while(_loc2_ != null)
      {
         this.bars.push(_loc2_);
         _loc2_.gotoAndStop(1);
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["bar" + _loc3_];
      }
   }
}
