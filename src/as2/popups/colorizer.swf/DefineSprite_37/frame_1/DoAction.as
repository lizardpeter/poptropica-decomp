function startLaser()
{
   shake();
   colored = false;
   var _loc3_ = new flash.filters.GlowFilter(colorPicker.newColor, 1, 40, 20, 2, 1);
   laser.filters = [_loc3_];
   laserColor.setRGB(colorPicker.newColor);
   laser._xscale = 0;
   laser.t = 0;
   laser._alpha = 0;
   laser.onEnterFrame = function()
   {
      this.t += 0.2;
      this._xscale = this._alpha = 100 * Math.sin(this.t);
      this._alpha = this._xscale * 0.5;
      if(this.t >= 1.5707963267948966 && !colored)
      {
         colored = true;
         if(hairSelected)
         {
            _parent.colorHair(colorPicker.newColor);
         }
         else
         {
            _parent.colorSkin(colorPicker.newColor);
         }
      }
      if(this.t >= 3.141592653589793)
      {
         this._alpha = 0;
         delete this.onEnterFrame;
      }
   };
}
function shake()
{
   mag = 2;
   t = 0;
   this.onEnterFrame = function()
   {
      t += 1.5;
      this._x = startX + mag * Math.sin(t);
      mag -= 0.1;
      if(mag <= 0)
      {
         this._x = startX;
         delete this.onEnterFrame;
      }
      _parent.addSteam();
   };
}
hairSelected = true;
colorHair.onRelease = function()
{
   startLaser();
   hairSelected = true;
};
colorSkin.onRelease = function()
{
   startLaser();
   hairSelected = false;
};
colorHair.onRollOver = colorSkin.onRollOver = _root.useArrow;
laser._alpha = 0;
var laserColor = new Color(laser);
startX = this._x;
