class CharLoader
{
   var cb;
   var char;
   var looper;
   var npc;
   var wait = 0;
   function CharLoader(theNpc, clip, callback)
   {
      this.npc = theNpc;
      this.char = theNpc.getClip();
      this.char._xscale = 100;
      this.looper = clip;
      clip.myLoader = this;
      this.cb = callback;
      this.char.loadMovie("char.swf");
      this.char.loadingFinished = false;
      clip.onEnterFrame = mx.utils.Delegate.create(this,this.testLoad);
   }
   function testLoad()
   {
      if(this.wait == 1)
      {
         this.char.nextFrame();
         delete this.looper.onEnterFrame;
         this.cb(this.npc);
         delete this.looper.myLoader;
         this.looper.removeMovieClip();
      }
      else if(this.char.loadingFinished == true)
      {
         this.wait = 1;
         this.char.createNPC(0,0,0,0,"random",undefined,"both");
         this.char.avatar.nextFrame();
      }
   }
}
