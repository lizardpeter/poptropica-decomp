class GuessButton extends MovieClip
{
   var handle;
   var onEnterFrame;
   var onRelease;
   var onRollOver;
   var standClip;
   var targetFunction;
   static var Char;
   static var Game;
   function GuessButton()
   {
      super();
      this.standClip._visible = false;
   }
   function doEnable()
   {
      this.onRollOver = _root.useArrow;
      this.onRelease = this.doClick;
      this.targetFunction = this.doArrive;
      this.gotoAndStop(3);
   }
   function doArrive()
   {
      this.onEnterFrame = this.turnHandle;
   }
   function turnHandle()
   {
      this.handle._rotation += (90 - this.handle._rotation) / 6;
      if(Math.abs(this.handle._rotation - 90) < 2)
      {
         this.handle._rotation = 90;
         delete this.onEnterFrame;
         Game.tryGuess();
      }
   }
   function doReset()
   {
      this.onEnterFrame = this.unturn;
   }
   function unturn()
   {
      this.handle._rotation += (- this.handle._rotation) / 6;
      if(this.handle._rotation < 1)
      {
         this.handle._rotation = 0;
         delete this.onEnterFrame;
      }
   }
   function doClick()
   {
      Char.clickClipTarget(this);
   }
   function doDisable()
   {
      delete this.onRollOver;
      delete this.onRelease;
      delete this.targetFunction;
      this.gotoAndStop(2);
   }
}
