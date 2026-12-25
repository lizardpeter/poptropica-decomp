class Statue extends MovieClip
{
   var baseX;
   var canMove;
   var char;
   var char_dx;
   var isOpen;
   var moveFunc;
   var onEnterFrame;
   var onRelease;
   var onRollOver;
   var pulling;
   function Statue()
   {
      super();
      this.baseX = this._x;
      this.canMove = false;
   }
   function init(player, movable, startX)
   {
      if(startX != null)
      {
         this._x = startX;
         this.isOpen = true;
      }
      this.char = player;
      if(movable)
      {
         this.doEnable();
      }
   }
   function doOpen()
   {
      var _loc2_ = this._x - this.baseX;
      if(Math.abs(this._x - this.baseX) >= this._width)
      {
         this.moveDone(true);
         return undefined;
      }
      if(this.char_dx < 0)
      {
         this._x += 4;
      }
      else
      {
         this._x -= 4;
      }
      this.char._x = this.char.targetX = this._x + this.char_dx;
   }
   function doClose()
   {
      var _loc2_ = this.baseX - this._x;
      if(Math.abs(_loc2_) <= 4)
      {
         this._x = this.baseX;
         this.moveDone(false);
         return undefined;
      }
      if(_loc2_ > 0)
      {
         this._x += 4;
      }
      else
      {
         this._x -= 4;
      }
      this.char._x = this.char.targetX = this._x + this.char_dx;
   }
   function doEnable()
   {
      this.canMove = true;
      this.onRelease = this.doClick;
      this.onRollOver = _root.useArrow;
   }
   function moveDone(nowOpen)
   {
      if(this.pulling == true)
      {
         this.char.avatar.gotoAndPlay("stopPull");
         this.pulling = false;
      }
      this.char.pushLeft = this.char.pushRight = false;
      this.char.targetX = this.char._x;
      this.isOpen = nowOpen;
      delete this.onEnterFrame;
      _root.takeClick._visible = false;
      this.moveFunc();
   }
   function doArrive()
   {
      _root.takeClick._visible = true;
      this.char.targetX = this.char._x;
      this.char_dx = this.char._x - this._x;
      if(this.isOpen == true)
      {
         if(this.char._x > this.baseX && this.char_dx < 0 || this.char._x < this.baseX && this.char_dx > 0)
         {
            if(this.char_dx < 0)
            {
               this.char._xscale = - this.char.charScale;
            }
            else
            {
               this.char._xscale = this.char.charScale;
            }
            this.pulling = true;
            this.char.avatar.gotoAndPlay("pull");
         }
         else if(this.char_dx > 0)
         {
            this.char._xscale = this.char.charScale;
            this.char.pushLeft = true;
         }
         else
         {
            this.char._xscale = - this.char.charScale;
            this.char.pushRight = true;
         }
         this.onEnterFrame = this.doClose;
      }
      else
      {
         if(this.char_dx > 0)
         {
            this.char._xscale = this.char.charScale;
            this.char.pushLeft = true;
         }
         else
         {
            this.char._xscale = - this.char.charScale;
            this.char.pushRight = true;
         }
         this.onEnterFrame = this.doOpen;
      }
   }
   function waitChar()
   {
      if(this.char.targetClip != this)
      {
         delete this.onEnterFrame;
      }
      if(this.char._y != this.char.ground)
      {
         return undefined;
      }
      if(Math.abs(this.char._x - this._x) <= this._width / 2)
      {
         delete this.onEnterFrame;
         this.doArrive();
      }
   }
   function doClick()
   {
      this.char.clickClipTarget(this);
      this.onEnterFrame = this.waitChar;
   }
   function doDisable()
   {
      delete this.onRelease;
      delete this.onRollOver;
      this.canMove = false;
   }
}
