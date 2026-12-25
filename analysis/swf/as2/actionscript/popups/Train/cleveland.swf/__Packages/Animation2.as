class Animation2 extends MovieClip
{
   var clip;
   var lastClipFrame;
   var onEnterFrame;
   var playing;
   function Animation2()
   {
      super();
      this.stop();
      this.clip.stop();
      this.playing = false;
      this._visible = false;
   }
   function doNext()
   {
      this.nextFrame();
      this.clip.stop();
   }
   function doStart()
   {
      this.lastClipFrame = this.clip._currentframe;
      this._visible = true;
      this.playing = true;
      this._alpha = 0;
      this.onEnterFrame = this.fadeIn;
   }
   function onPause()
   {
      this.onEnterFrame = this.fadeOut;
   }
   function fadeIn()
   {
      this._alpha += 10;
      if(this.lastClipFrame == this.clip._currentframe)
      {
         if(this._alpha > 40)
         {
            this.clip.play();
         }
      }
      if(this._alpha >= 100)
      {
         this.onEnterFrame = this.waitAnimation;
      }
   }
   function waitAnimation()
   {
      if(this.lastClipFrame == this.clip._currentframe)
      {
         this.onEnterFrame = this.fadeOut;
      }
      else
      {
         this.lastClipFrame = this.clip._currentframe;
      }
   }
   function fadeOut()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
         if(this.lastClipFrame == this.clip._totalframes)
         {
            this.doNext();
         }
         this.playing = false;
         this._parent.animationDone();
      }
   }
}
