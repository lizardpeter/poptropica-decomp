function waitLoad()
{
   if(this.getBytesLoaded() < this.getBytesTotal())
   {
      return undefined;
   }
   delete this.onEnterFrame;
   nextFrame();
}
stop();
this.onEnterFrame = waitLoad;
