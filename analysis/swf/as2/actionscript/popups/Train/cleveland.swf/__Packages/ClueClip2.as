class ClueClip2 extends MovieClip
{
   var onEnterFrame;
   var onRelease;
   var onReleaseOutside;
   var onRollOut;
   var onRollOver;
   var sayObj;
   var shine;
   static var MAX_SHINE = 54;
   function ClueClip2()
   {
      super();
      this.shine._alpha = 0;
      this.shine._visible = false;
   }
   function init(mySayObj, index)
   {
      this.sayObj = mySayObj;
      this.gotoAndStop(index);
      this.onRelease = this.doClick;
      this.onRollOver = this.doOver;
      this.onRollOut = this.onReleaseOutside = this.doOut;
   }
   function doOver()
   {
      _root.useArrow();
      this.shine._visible = true;
      this.onEnterFrame = this.doShine;
   }
   function doOut()
   {
      _root.pointer.gotoAndStop("arrow");
      this.onEnterFrame = this.endShine;
   }
   function doClick()
   {
      this._parent._parent.doSayObj(this.sayObj);
   }
   function doRemove()
   {
      this.enabled = false;
      this.onEnterFrame = this.animateOut;
   }
   function doShine()
   {
      this.shine._alpha += (MAX_SHINE - this.shine._alpha) / 10;
      if(Math.abs(this.shine._alpha - MAX_SHINE) < 1)
      {
         delete this.onEnterFrame;
      }
   }
   function endShine()
   {
      this.shine._alpha -= this.shine._alpha / 8;
      if(Math.abs(this.shine._alpha) < 2)
      {
         this.shine._alpha = 0;
         delete this.onEnterFrame;
      }
   }
   function animateOut()
   {
      this._alpha += (- this._alpha) / 10;
      if(this._alpha < 4)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   }
}
