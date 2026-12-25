function turnOnScreen()
{
   fuelDrip._visible = false;
   dial1.fldClip.fld.text = 0;
   dial2.fldClip.fld.text = 0;
   _parent.onEnterFrame = function()
   {
      if(screenStuff < 100)
      {
         screenStuff += screenStuff / 2;
         screenOn_mc._xscale = screenStuff;
         screenOn_mc._yscale = screenStuff;
         screenOn_mc._alpha = screenStuff;
         num1_mc._alpha = screenStuff;
         num2_mc._alpha = screenStuff;
         dial1.dialLight.nextFrame();
         dial2.dialLight.nextFrame();
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   screenOn_mc.stat1.gotoAndPlay("start");
}
function shakeScreen()
{
   this.i = 90;
   this.X = _parent._x;
   this.Y = _parent._y;
   this.onEnterFrame = function()
   {
      offsetX = Math.random() * 10 - 5;
      offsetY = Math.random() * 10 - 5;
      _parent._x = this.X + offsetX;
      _parent._y = this.Y + offsetY;
      this.i--;
      if(this.i <= 0)
      {
         _root.char.avatar.deleteItem(110);
         _root.popup("astro_launch.swf",true);
         delete this.onEnterFrame;
      }
   };
}
screenStuff = screenOn_mc._xscale;
notOn = true;
goodRodX = goodRod._x;
goodRodY = goodRod._y;
flashing = false;
if(_root.char.avatar.checkItem(110) || _root == _parent)
{
   goodRod._visible = true;
}
else
{
   goodRod._visible = false;
}
goodRod.onPress = function()
{
   if(notOn)
   {
      this.startDrag();
   }
};
goodRod.onRelease = goodRod.onReleaseOutside = function()
{
   if(notOn)
   {
      this.stopDrag();
      if(this.hitTest(brokenRod))
      {
         brokenRod._visible = false;
         this._x = brokenRod._x;
         this._y = brokenRod._y;
         turnOnScreen();
         notOn = false;
         this.gotoAndStop(1);
         this.enabled = false;
      }
      else
      {
         this._x = goodRodX;
         this._y = goodRodY;
      }
   }
};
dial1.fldClip = num1_mc;
dial2.fldClip = num2_mc;
btnLaunch.onRelease = function()
{
   var _loc5_;
   var _loc4_;
   if(!notOn)
   {
      _loc5_ = dial1.fldClip.fld.text;
      _loc4_ = dial2.fldClip.fld.text;
      if(_loc5_ == 56 && _loc4_ == 52)
      {
         _root.popupBack.btnClose._visible = false;
         _parent.screen.screenOn_mc.gotoAndStop(2);
         trace(_parent.screen.screenOn_mc.message_text.text);
         _parent.screen.screenOn_mc.message_text.text = "\n\nLAUNCHING";
         _parent.screen.screenOn_mc.message_text._visible = false;
         _parent.screen.screenOn_mc.i = 50;
         _parent.screen.screenOn_mc.onEnterFrame = function()
         {
            if(Math.floor(this.i / 10) % 2)
            {
               this.message_text._visible = false;
            }
            else
            {
               this.message_text._visible = true;
            }
            if(this.i == 0)
            {
               shakeScreen();
            }
            this.i--;
         };
      }
      else if(_loc5_ == 73 && _loc4_ == 83)
      {
         flashing = true;
         _parent.screen.screenOn_mc.gotoAndStop(2);
         _parent.screen.screenOn_mc.message_text.text = "ICE PLANET\n\nNOT ENOUGH FUEL TO REACH DESTINATION";
         _parent.screen.screenOn_mc.message_text._visible = false;
         _parent.screen.screenOn_mc.i = 0;
         _parent.screen.screenOn_mc.onEnterFrame = function()
         {
            if(!(this.i % 10))
            {
               this.message_text._visible = true;
            }
            if(!(this.i % 30))
            {
               this.message_text._visible = false;
            }
            if(!flashing)
            {
               delete this.onEnterFrame;
               this.gotoAndStop(1);
            }
            this.i++;
         };
      }
      else if(_loc5_ == 15 && _loc4_ == 15)
      {
         flashing = true;
         _parent.screen.screenOn_mc.gotoAndStop(2);
         _parent.screen.screenOn_mc.message_text.text = "JUNGLE PLANET\n\nNOT ENOUGH FUEL TO REACH DESTINATION";
         _parent.screen.screenOn_mc.message_text._visible = false;
         _parent.screen.screenOn_mc.i = 0;
         _parent.screen.screenOn_mc.onEnterFrame = function()
         {
            if(!(this.i % 10))
            {
               this.message_text._visible = true;
            }
            if(!(this.i % 30))
            {
               this.message_text._visible = false;
            }
            if(!flashing)
            {
               delete this.onEnterFrame;
               this.gotoAndStop(1);
            }
            this.i++;
         };
      }
      else if(_loc5_ == 83 && _loc4_ == 20)
      {
         flashing = true;
         _parent.screen.screenOn_mc.gotoAndStop(2);
         _parent.screen.screenOn_mc.message_text.text = "FIRE PLANET\n\nNOT ENOUGH FUEL TO REACH DESTINATION";
         _parent.screen.screenOn_mc.message_text._visible = false;
         _parent.screen.screenOn_mc.i = 0;
         _parent.screen.screenOn_mc.onEnterFrame = function()
         {
            if(!(this.i % 10))
            {
               this.message_text._visible = true;
            }
            if(!(this.i % 30))
            {
               this.message_text._visible = false;
            }
            if(!flashing)
            {
               delete this.onEnterFrame;
               this.gotoAndStop(1);
            }
            this.i++;
         };
      }
      else
      {
         flashing = true;
         _parent.screen.screenOn_mc.gotoAndStop(2);
         _parent.screen.screenOn_mc.message_text.text = "\n\nINVALID DESTINATION";
         _parent.screen.screenOn_mc.message_text._visible = false;
         _parent.screen.screenOn_mc.i = 0;
         _parent.screen.screenOn_mc.onEnterFrame = function()
         {
            if(!(this.i % 10))
            {
               this.message_text._visible = true;
            }
            if(!(this.i % 30))
            {
               this.message_text._visible = false;
            }
            if(!flashing)
            {
               delete this.onEnterFrame;
               this.gotoAndStop(1);
            }
            this.i++;
         };
      }
   }
   else
   {
      trace("qwer");
   }
};
