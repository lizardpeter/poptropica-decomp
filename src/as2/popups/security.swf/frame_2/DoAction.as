stop();
maskCount = 0;
numCut = 0;
if(_root.camera.scene.char.avatar.checkEvent("cutSurveillance"))
{
   wire1.setMask(wm1);
   wire2.setMask(wm2);
   wire3.setMask(wm3);
   lightBulb.nextFrame();
}
else if(_root.camera.scene.char.avatar.checkItem(41))
{
   haveCutters = true;
   _root.pointer._visible = false;
   cutters.onEnterFrame = function()
   {
      this._x = _xmouse;
      this._y = _ymouse;
      this._rotation = (_ymouse - stageHeight / 2) / 3;
      if(_ymouse < 50)
      {
         _root.pointer._visible = true;
         this._visible = false;
      }
      else
      {
         _root.pointer._visible = false;
         this._visible = true;
      }
   };
   wire1.onRollOver = wire2.onRollOver = wire3.onRollOver = function()
   {
      cutters.gotoAndPlay("over");
      glow.alpha = 1;
      cutters.filters = [glow];
   };
   wire1.onRollOut = wire2.onRollOut = wire3.onRollOut = function()
   {
      cutters.gotoAndPlay("out");
      glow.alpha = 0;
      cutters.filters = [glow];
   };
   wire1.onPress = wire2.onPress = wire3.onPress = function()
   {
      numCut++;
      if(numCut >= 3)
      {
         _root.camera.scene.char.avatar.completeEvent("cutSurveillance");
         lightBulb.nextFrame();
      }
      cutters.gotoAndPlay("close");
      glow.alpha = 0;
      cutters.filters = [glow];
      maskCount++;
      wireMask = attachMovie("WireMask", "wireMask" + maskCount, maskCount);
      wireMask._x = _xmouse - 20;
      wireMask._y = _ymouse;
      wireMask._rotation = cutters._rotation;
      this.setMask(wireMask);
      delete this.onPress;
      delete this.onRollOver;
      delete this.onRollOut;
      this.mag = 4;
      this.canMove = true;
      this._y = this.startY;
      this.onEnterFrame = function()
      {
         if(this.canMove)
         {
            this.mag -= 1;
            this._y += this.mag;
            if(this.mag == 0)
            {
               delete this.onEnterFrame;
               this._y = this.startY;
            }
            this.canMove = false;
         }
         else
         {
            this._y = this.startY;
            this.canMove = true;
         }
      };
   };
}
else
{
   cutters._visible = false;
   wire1.onPress = wire2.onPress = wire3.onPress = function()
   {
      this.mag = 4;
      this.canMove = true;
      this._y = this.startY;
      this.onEnterFrame = function()
      {
         if(this.canMove)
         {
            this.mag -= 1;
            this._y += this.mag;
            if(this.mag == 0)
            {
               delete this.onEnterFrame;
               this._y = this.startY;
            }
            this.canMove = false;
         }
         else
         {
            this._y = this.startY;
            this.canMove = true;
         }
      };
   };
}
var glow = new flash.filters.GlowFilter(16777215, 0.5, 4, 4, 2, 1);
