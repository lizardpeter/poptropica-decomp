function waitLoad()
{
   if(this.getBytesLoaded() < this.getBytesTotal())
   {
      return;
   }
   delete this.onEnterFrame;
   nextFrame();
}
stop();
this.onEnterFrame = waitLoad;
