class PullChain extends MovieClip
{
   var baseY;
   var chain;
   var onEnterFrame;
   var onRelease;
   var onRollOver;
   var pullFunc;
   var targetFunction;
   var timer;
   function PullChain()
   {
      super();
      _root.convertToBitmap(this.chain,false);
   }
   function init(f)
   {
      this.pullFunc = f;
      this.baseY = this.chain._y;
      this.onRollOver = _root.useArrow;
      this.onRelease = this.doClick;
   }
   function doClick()
   {
      this.targetFunction = this.doPull;
      this._parent.char.clickClipTarget(this);
   }
   function doPull()
   {
      delete this.onRelease;
      delete this.onRollOver;
      this.timer = 0;
      this._parent.char.avatar.gotoAndPlay();
      this.onEnterFrame = this.doDown;
   }
   function doDown()
   {
      this.timer += 0.1;
      this.chain._y = this.baseY + 14 * Math.sin(this.timer);
      if(this.timer >= 1.5707963267948966)
      {
         this.pullFunc();
         this.onEnterFrame = this.doUp;
      }
   }
   function doUp()
   {
      this.timer -= 0.1;
      this.chain._y = this.baseY + 14 * Math.sin(this.timer);
      if(this.timer <= 0)
      {
         delete this.onEnterFrame;
         this.chain._y = this.baseY;
         this.onRelease = this.doClick;
         this.onRollOver = _root.useArrow;
      }
   }
   function setPullFunc(f)
   {
      this.pullFunc = f;
   }
   function disable()
   {
      delete this.onRelease;
      delete this.onRollOver;
      delete this.targetFunction;
   }
}
