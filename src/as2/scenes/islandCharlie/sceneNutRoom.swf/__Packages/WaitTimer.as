class WaitTimer
{
   function WaitTimer(clip, client, f)
   {
      this.ticker = clip;
      this.user = client;
      this.func = f;
      this.del = mx.utils.Delegate.create(this, this.doTick);
   }
   function doWait(time, f, u) /*: 5 4 3 2 */
   {
      this.timer = this.maxTime = time;
      this.ticker.onEnterFrame = this.del;
      if(u != null)
      {
         this.user = u;
      }
      if(f != null)
      {
         this.func = f;
      }
   }
   function doTick()
   {
      if(--this.timer > 0)
      {
         return;
      }
      if(this.repeat != true)
      {
         delete this.ticker.onEnterFrame;
      }
      else
      {
         this.timer = this.maxTime;
      }
      this.func.apply(this.user);
   }
   function setUser(u, f)
   {
      this.user = u;
      if(f != null)
      {
         this.func = f;
      }
   }
   function setTicker(mc)
   {
      if(this.ticker.onEnterFrame == this.del)
      {
         delete this.ticker.onEnterFrame;
         mc.onEnterFrame = this.del;
      }
      this.ticker = mc;
   }
   function setRepeat(b)
   {
      this.repeat = b;
   }
}
