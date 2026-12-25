class BonusCard extends MovieClip
{
   var ball;
   var dropped;
   var onEnterFrame;
   var onRelease;
   var onRollOver;
   var onTakeCard;
   var plat;
   var vector;
   var vy;
   function BonusCard()
   {
      super();
   }
   function init(takeFunc)
   {
      this.dropped = false;
      this.plat = this._parent.batPlat;
      this.onTakeCard = takeFunc;
      this.onRollOver = _root.useArrow;
      _root.convertToBitmap(this.vector);
   }
   function doUpdate()
   {
      this.vy = 0.96 * (this.vy + 1.4);
      this._y += this.vy;
      if(this._y > this.plat._y)
      {
         this._y = this.plat._y;
         this.vy = 0;
         delete this.onEnterFrame;
         this.hitGround();
      }
   }
   function hitGround()
   {
      this.onRollOver = _root.useArrow;
      this.onRelease = this.doClick;
      this._parent.panChar = this._parent.char;
      _root.takeClick._visible = false;
   }
   function doClick()
   {
      this._parent.char.clickClipTarget(this);
   }
   function targetFunction()
   {
      this.onTakeCard(this);
   }
   function trackBall(b)
   {
      this.ball = b;
      _root.takeClick._visible = true;
      this._parent.panChar = b;
      this.onEnterFrame = this.waitHit;
   }
   function waitHit()
   {
      if(this.ball.vx == 0 && this.ball.vy == 0)
      {
         delete this.onEnterFrame;
         this.ball = null;
         _root.takeClick._visible = false;
         this._parent.panChar = this._parent.char;
      }
      else if(this.hitTest(this.ball))
      {
         this.dropped = true;
         this.vy = this.ball.vy / 4;
         this._parent.panChar = this;
         this.onEnterFrame = this.doUpdate;
      }
   }
}
