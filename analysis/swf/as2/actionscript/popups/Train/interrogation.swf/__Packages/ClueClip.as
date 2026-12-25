class ClueClip extends MovieClip
{
   var clue;
   var onEnterFrame;
   var onRelease;
   var onReleaseOutside;
   var onRollOut;
   var onRollOver;
   var shine;
   var vs;
   static var TipClip;
   static var MAX_SHINE = 54;
   function ClueClip()
   {
      super();
      this.shine._alpha = 0;
      this.shine._visible = false;
   }
   function init(myClue)
   {
      this.clue = myClue;
      this.gotoAndStop(myClue.getID());
      this.onRelease = this.doClick;
      this.onRollOver = this.doOver;
      this.onRollOut = this.onReleaseOutside = this.doOut;
   }
   function doOver()
   {
      _root.useArrow();
      this.shine._visible = true;
      TipClip.startWait(this.clue.getDisplayName());
      this.onEnterFrame = this.doShine;
   }
   function doOut()
   {
      TipClip.stopTip();
      _root.pointer.gotoAndStop("arrow");
      this.onEnterFrame = this.endShine;
   }
   function doClick()
   {
      this._parent._parent.doClue(this.clue);
   }
   function doRemove()
   {
      this.enabled = false;
      this.onEnterFrame = this.animateOut;
   }
   function doAdd()
   {
      this.enabled = false;
      this.vs = 0;
      this._xscale = this._yscale = 0;
      this.onEnterFrame = this.animateIn;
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
   function animateIn()
   {
      this.vs = 0.82 * (this.vs + 0.22 * (100 - this._xscale));
      this._xscale = this._yscale += this.vs;
      if(Math.abs(this.vs) < 2 && Math.abs(this._xscale - 100) < 2)
      {
         delete this.onEnterFrame;
         this.enabled = true;
         this.vs = 0;
         this._xscale = this._yscale = 100;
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
