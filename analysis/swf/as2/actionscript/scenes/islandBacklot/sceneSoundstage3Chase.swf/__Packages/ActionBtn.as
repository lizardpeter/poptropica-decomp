class ActionBtn extends MovieClip
{
   var clickFunc;
   var onRelease;
   var onReleaseOutside;
   var onRollOut;
   var onRollOver;
   function ActionBtn()
   {
      super();
      this.gotoAndStop(1);
   }
   function doClick()
   {
      this.gotoAndStop(2);
      delete this.onRollOut;
      delete this.onRollOver;
      this.clickFunc();
   }
   function doEnable()
   {
      this.gotoAndStop(1);
      this.onRelease = this.doClick;
      this.onRollOver = this.doRoll;
      this.onRollOut = this.onReleaseOutside = this.doRollOut;
   }
   function doRoll()
   {
      _root.useArrow();
      this.gotoAndStop(3);
   }
   function doRollOut()
   {
      this.gotoAndStop(1);
   }
   function doDisable()
   {
      delete this.onRelease;
      delete this.onRollOver;
   }
}
