class code.BiggestPumpkin.Pumpkin extends MovieClip
{
   var _weight;
   var initX;
   var initY;
   var onEnterFrame;
   var onPress;
   var onRelease;
   var onReleaseOutside;
   var onRollOver;
   var dragging = false;
   var gravity = 1.2;
   var ySpeed = 0;
   var _onScale = "";
   function Pumpkin()
   {
      super();
      this.initX = this._x;
      this.initY = this._y;
      this.onPress = function()
      {
         this.press();
      };
      this.onRelease = this.onReleaseOutside = function()
      {
         this.release();
      };
      this.onRollOver = function()
      {
         _root.useArrow();
      };
      this.onEnterFrame = this.enterFrame;
   }
   function resetPumpkin(weight)
   {
      this._onScale = "";
      this.ySpeed = 0;
      this._weight = weight;
      this._x = this.initX;
      this._y = this.initY;
   }
   function fall()
   {
      this._onScale = "";
   }
   function get weight()
   {
      return this._weight.valueOf();
   }
   function get onScale()
   {
      return this._onScale.valueOf();
   }
   function press()
   {
      this.swapDepths(this._parent.getNextHighestDepth());
      this.ySpeed = 0;
      this.dragging = true;
      this.startDrag();
      if(this._onScale != "")
      {
         this._parent.removePumpkin(this);
      }
   }
   function release()
   {
      this.dragging = false;
      this.stopDrag();
      this.detectProximity();
   }
   function enterFrame()
   {
      if(!this.dragging)
      {
         if(this.shouldMove())
         {
            this.ySpeed += this.gravity;
            if(this._y + this.ySpeed > this.initY)
            {
               this._y += this.ySpeed / 3;
            }
            else
            {
               this._y += this.ySpeed;
            }
         }
      }
   }
   function shouldMove()
   {
      var _loc2_ = false;
      if(this._y < this.initY)
      {
         _loc2_ = true;
      }
      else
      {
         this._y = this.initY;
         _loc2_ = false;
      }
      if(this.onScale != "")
      {
         _loc2_ = false;
      }
      return _loc2_;
   }
   function detectProximity()
   {
      var _loc2_ = this._onScale;
      if(this.hitTest(this._parent.scale.leftPlatform.hit))
      {
         this._onScale = "left";
      }
      else if(this.hitTest(this._parent.scale.rightPlatform.hit))
      {
         this._onScale = "right";
      }
      else if(this.hitTest(this._parent.lucy))
      {
         this._onScale = "lucy";
      }
      else
      {
         this._onScale = "";
      }
      if(this.onScale != "")
      {
         this._parent.placePumpkin(this);
      }
      else if(_loc2_ != "")
      {
      }
   }
}
