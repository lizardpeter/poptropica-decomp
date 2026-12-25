class PunchingBag extends MovieClip
{
   var char;
   var count;
   var fldCount;
   var onEnterFrame;
   var punchHit;
   var punching;
   var timer;
   function PunchingBag()
   {
      super();
      this.punching = false;
      this.setCount(0);
   }
   function init(ch, pHit)
   {
      this.char = ch;
      this.punchHit = pHit;
      this.punchHit.onRollOver = _root.useArrow;
      this.punchHit.onRelease = Delegate.create(this,this.clickPunch);
      this.punchHit.targetFunction = Delegate.create(this,this.startPunch);
   }
   function clickPunch()
   {
      this.char.clickClipTarget(this.punchHit);
   }
   function startPunch()
   {
      this.char._xscale = - this.char.charScale;
      this.char.action("attack");
      this.timer = 0;
      this.onEnterFrame = this.waitPunch;
   }
   function waitPunch()
   {
      if(this.timer++ == 15)
      {
         delete this.onEnterFrame();
         this.punch();
      }
   }
   function punch()
   {
      if(this.punching != true)
      {
         this.play();
         this.punching = true;
      }
   }
   function punchCount()
   {
      this.count = this.count + 1;
      if(this.count > 99)
      {
         this.count = 0;
      }
      if(this.count < 10)
      {
         this.fldCount.text = "0" + this.count;
      }
      else
      {
         this.fldCount.text = String(this.count);
      }
   }
   function setCount(cnt)
   {
      if(cnt > 99)
      {
         cnt = 0;
      }
      else if(cnt < 0)
      {
         cnt = 0;
      }
      this.count = cnt;
      if(cnt < 10)
      {
         this.fldCount.text = "0" + cnt;
      }
      else
      {
         this.fldCount.text = String(cnt);
      }
   }
   function getCount()
   {
      return this.count;
   }
   function punchDone()
   {
      this.punching = false;
   }
}
