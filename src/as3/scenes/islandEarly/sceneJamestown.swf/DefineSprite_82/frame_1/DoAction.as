function chooseTarget()
{
   targetX = Math.random() * distance - distance / 2 + startX;
}
stop();
interaction = "phrase";
isPlayer = true;
npc = true;
var coordinates = new Object();
speed = 0;
walkSpeed = 4;
xScale = this._xscale;
targetX = this._x;
startX = this._x;
tracking = false;
engaged = false;
charScale = 120;
this.onPress = function()
{
   _root.hideSay(_parent.char);
   _root.hideSay(_parent.char.targetPlayer);
   _root.hideSay(this);
   clickMe();
   targetX = this._x;
   _parent.useTargetControl = true;
   _parent.char.clickTarget(this._x - 110 * Math.abs(this._xscale) / this._xscale, this._y - 20);
   tracking = true;
   engaged = true;
   _parent.char.targetPlayer = this;
};
this.onRollOver = _root.useArrow;
this.onEnterFrame = function()
{
   if(Math.random() * 200 < 1)
   {
      eyelids.play();
   }
   if(Math.random() * 100 < 1 && engaged == false)
   {
      chooseTarget();
   }
   if(targetX < this._x - 10)
   {
      speed = -walkSpeed;
      this._xscale = xScale;
      play();
   }
   else if(targetX > this._x + 10)
   {
      speed = walkSpeed;
      this._xscale = -xScale;
      play();
   }
   else
   {
      speed = 0;
      gotoAndStop("start");
   }
   this._x += speed;
   if(tracking)
   {
      if(Math.abs(_parent.char._x - (this._x - 110 * Math.abs(this._xscale) / this._xscale)) < 200)
      {
         _parent.char.maxSpeed += (_parent.char.walkMaxSpeed - _parent.char.maxSpeed) / 4;
      }
      else
      {
         _parent.char.maxSpeed = _parent.char.runMaxSpeed;
      }
      if(Math.abs(this._x - 110 * Math.abs(this._xscale) / this._xscale - _parent.char._x) < 21 && Math.abs(this._y - 20 - _parent.char._y) < 30)
      {
         tracking = false;
         _parent.useTargetControl = false;
         _parent.char.speed = 0;
         _parent.char._xscale = -100 * this._xscale / Math.abs(this._xscale);
         _parent.char._xscale = -_parent.char.charScale * this._xscale / Math.abs(this._xscale);
         if(completed)
         {
            _root.showSay(this, "Thanks for your help!");
         }
         else if(finish)
         {
            _root.showSay(this, finishText);
            this.sayFunction = function()
            {
               _root.pickedItem = itemNum;
               _root.giveTarget = this;
               _root.popup("givecard.swf");
               this.giveFunction = function()
               {
                  runFinish();
               };
               this.sayFunction = null;
            };
         }
         else if(finish2)
         {
            _root.showSay(this, finishText2);
            this.sayFunction = function()
            {
               _root.pickedItem = itemNum;
               _root.giveTarget = this;
               _root.popup("givecard.swf");
               this.giveFunction = function()
               {
                  runFinish();
               };
               this.sayFunction = null;
            };
         }
         else
         {
            _root.showSay(this, talkyText);
         }
      }
   }
};
