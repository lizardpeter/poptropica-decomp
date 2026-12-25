damp = 0.96;
r = 0;
accr = 0;
large_mc._xscale = large_mc._yscale = 0;
myDate = new Date();
myYear = myDate.getFullYear();
startYear = yr = 1800;
numYears = myYear - startYear;
numDegrees = 360 * numYears / 10;
inc = numYears / numDegrees;
rotations = 0;
xnum = 0;
zoom_btn.enabled = false;
zoom_btn.onPress = function()
{
   _parent.page_mc.scaleTo(255, 1);
   _parent.page_mc.slideTo(357, 207, 1);
   large_mc.scaleTo(100, 1);
   _root.camera.scene.microwon = true;
};
zoom_btn.onRollOver = function()
{
   _root.pointer.gotoAndStop("click");
};
zoom_btn.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
knob1.onRollOver = knob2.onRollOver = function()
{
   _root.pointer.gotoAndStop("click");
};
knob1.onRollOut = knob2.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
knob1.onPress = knob2.onPress = function()
{
   dragging = true;
   a = _ymouse - this._y;
   b = _xmouse - this._x;
   oldr = Math.atan2(a, b) * 180 / 3.141592653589793;
   light.gotoAndStop(1);
   zoom_btn.gotoAndStop(1);
   zoom_btn.enabled = false;
   if(this._name == "knob2")
   {
      delete knob1.onEnterFrame;
   }
   else
   {
      delete knob2.onEnterFrame;
   }
   this.dragAndRotate();
};
knob1.onRelease = knob1.onReleaseOutside = knob2.onRelease = knob2.onReleaseOutside = function()
{
   dragging = false;
};
MovieClip.prototype.dragAndRotate = function() /*: 4 */
{
   this.onEnterFrame = function()
   {
      if(dragging)
      {
         disy = _ymouse - this._y;
         disx = _xmouse - this._x;
         r = Math.atan2(disy, disx) * 180 / 3.141592653589793;
         if(r - oldr > 160 || r - oldr < -160)
         {
            accr = 0 + accr;
         }
         else
         {
            accr = (r - oldr + accr) / 2;
         }
         lastYear = yr;
         if(accr + yr <= myYear && accr + yr >= 1800)
         {
            rotations += accr;
            this._rotation += accr;
            yr = 1800 + Math.floor(rotations * inc);
            getYear();
            oldr = r;
         }
         else
         {
            if(accr + yr > myYear)
            {
               yr = myYear;
               rotations = numDegrees;
            }
            else if(accr + yr < 1800)
            {
               yr = 1800;
               rotations = 0;
            }
            getYear();
            oldr = 0;
         }
      }
      else
      {
         lastYear = yr;
         if(accr + yr <= myYear && accr + yr >= 1800)
         {
            rotations += accr;
            this._rotation += accr;
            if(Math.pow(accr, 2) > 0.0001)
            {
               accr *= damp;
            }
            else
            {
               accr = 0;
            }
            yr = 1800 + Math.floor(rotations * inc);
            getYear();
            oldr = this._rotation;
         }
         else
         {
            if(accr + yr > myYear)
            {
               yr = myYear;
               rotations = numDegrees;
            }
            else if(accr + yr < 1800)
            {
               yr = 1800;
               rotations = 0;
            }
            getYear();
            accr = 0;
            oldr = 0;
         }
         if(yr == 1929)
         {
            light.gotoAndStop(2);
            zoom_btn.gotoAndStop(2);
            zoom_btn.enabled = true;
         }
         else
         {
            light.gotoAndStop(1);
            zoom_btn.gotoAndStop(1);
            zoom_btn.enabled = false;
         }
      }
      speed = xblur = accr;
      if(accr < 0)
      {
         xblur = -accr;
      }
      if(xblur > 20)
      {
         xblur = 20;
      }
      var _loc3_ = new flash.filters.BlurFilter(xblur, 0, 4);
      var _loc2_ = [_loc3_];
      paperscroll.filters = newspaper_plot.filters = _loc2_;
      if(this._name == "knob2")
      {
         knob1._rotation = knob2._rotation;
      }
      else
      {
         knob2._rotation = knob1._rotation;
      }
      if(yr > 1924 && yr < 1934)
      {
         num = -200 + (yr - 1924) * 40;
         myVar = num - (num - newspaper_plot._x) / speed;
         if(speed < 1)
         {
            newspaper_plot._x = num;
            paperscroll._x = xnum = num;
         }
         else
         {
            newspaper_plot._x = myVar;
            paperscroll._x = xnum = myVar;
         }
      }
      else
      {
         if(yr <= 1924)
         {
            newspaper_plot._x = -200;
         }
         if(yr > 1934)
         {
            newspaper_plot._x = 200;
         }
      }
      pnum = xnum + (yr - lastYear) * 40;
      if(pnum < -600 || pnum > 600)
      {
         paperscroll._x = 0;
         pnum = (yr - lastYear) * 40;
      }
      xnum = pnum;
      myVar = pnum - (pnum - paperscroll._x) / speed;
      if(speed < 1)
      {
         paperscroll._x = pnum;
      }
      else
      {
         paperscroll._x = myVar;
      }
   };
};
getYear = function()
{
   year = yr.toString().substr(0, 1) + "  " + yr.toString().substr(1, 1) + "  " + yr.toString().substr(2, 1) + "  " + yr.toString().substr(3, 1);
};
getYear();
