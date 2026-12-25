class CharLoader
{
   var wait = 0;
   function CharLoader(theNpc, clip, callback, waitTime) /*: 6 4 2 5 3 */
   {
      this.npc = theNpc;
      this.char = theNpc.getClip();
      this.char._xscale = 100;
      this.looper = clip;
      clip.myLoader = this;
      this.cb = callback;
      this.char.loadMovie("char.swf");
      this.char._visible = false;
      this.char.loadingFinished = false;
      if(waitTime == null)
      {
         this.wait = 1;
      }
      else
      {
         this.wait = waitTime;
      }
      clip.onEnterFrame = mx.utils.Delegate.create(this, this.testLoad);
   }
   function testLoad()
   {
      this.char._visible = false;
      if(this.char.loadingFinished == true)
      {
         this.char._xscale = this.char._yscale = 100;
         _loc2_ = Math.random();
         if(_loc2_ < 0.333)
         {
            this.char.createNPC(0, 0, 0, 0, "specific", 0, 1, 16506827, 10971664, 1, 1, 1, "z_evilcarrot", 1, "pdaisy", "pfootball1", 1, 1, 1, 1);
         }
         else if(_loc2_ < 0.666)
         {
            this.char.createNPC(0, 0, 0, 0, "specific", 0, 1, 16506827, 10971664, 1, 1, 1, "z_eviltomato", 1, "pdaisy", "pfootball1", 1, 1, 1, 1);
         }
         else
         {
            this.char.createNPC(0, 0, 0, 0, "specific", 0, 1, 16506827, 10971664, 1, 1, 1, "z_evilradish", 1, "pdaisy", "pfootball1", 1, 1, 1, 1);
            this.char.avatar.neck._y += 70;
         }
         this.char.avatar.nextFrame();
         this.looper.onEnterFrame = mx.utils.Delegate.create(this, this.doWait);
      }
   }
   function doWait()
   {
      if(--this.wait <= 0)
      {
         this.char.nextFrame();
         delete this.looper.onEnterFrame;
         this.cb(this.npc);
         delete this.looper.myLoader;
         this.looper.removeMovieClip();
      }
   }
}
