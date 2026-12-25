function init()
{
   _visible = true;
   onEnterFrame = drawFace;
   holmes._xscale = 0;
   holmes._yscale = 5;
   holmes._x = w / 2;
   holmes._y = h / 2;
   holmes.onEnterFrame = growScreen;
}
function growScreen()
{
   this._xscale += 20;
   if(this._xscale >= 100)
   {
      this._xscale = 100;
      this._yscale += 20;
   }
   if(this._yscale >= 100)
   {
      delete this.onEnterFrame;
      this._xscale = this._yscale = 100;
      this._x = 0;
      this._y = 0;
   }
   this._x = w / 2 - this._xscale / 100 * w / 2;
   this._y = h / 2 - this._yscale / 100 * h / 2;
}
function drawFace()
{
   if(talking)
   {
      talkingT += 0.4;
      amp = 45 * Math.sin(talkingT);
   }
   else
   {
      amp = 5;
   }
   if(mouthOffsetY < - mouthMaxOffset)
   {
      mouthOffsetY = - mouthMaxOffset;
   }
   else if(mouthOffsetY > mouthMaxOffset)
   {
      mouthOffsetY = mouthMaxOffset;
   }
   if(mouthOffsetY > 0)
   {
      holmes.filters = redFilters;
   }
   else
   {
      holmes.filters = null;
   }
   holmes.mouth.clear();
   holmes.mouth.lineStyle(mouthThickness,mouthColor);
   ampDir = 1;
   t += - frequency;
   if(t < (- spacing) * 2)
   {
      t += spacing * 2;
   }
   mouthX = t;
   mouthY = mouthBaseY;
   holmes.mouth.moveTo(mouthX,mouthY);
   while(mouthX < w)
   {
      mouthX += spacing;
      offsetFactor = Math.abs(w / 2 - mouthX) / (w / 2);
      mouthY = mouthBaseY;
      ampDir *= -1;
      holmes.mouth.curveTo(mouthX - spacing / 2,mouthY + ampDir * amp * (1 - offsetFactor),mouthX,mouthY);
   }
   if(!holmes.eye.blinking && Math.random() * 30 < 1)
   {
      holmes.eye.t = 0;
      holmes.eye.blinking = true;
   }
   if(holmes.eye.blinking)
   {
      holmes.eye.t += 0.5;
      holmes.eye._yscale = 50 + 50 * Math.cos(holmes.eye.t);
      if(holmes.eye.t >= 6.283185307179586)
      {
         holmes.eye.blinking = false;
         holmes.eye._yscale = 100;
      }
   }
   browScale += (browScaleTarget - browScale) / 4;
   browScaleTarget = (- mouthOffsetY) * (100 / mouthMaxOffset) * 0.5;
   holmes.brow._yscale = browScale * (holmes.eye._yscale / 100);
   if(Math.abs(holmes.brow._yscale) < 0.1)
   {
      holmes.brow._yscale = 0.1;
   }
   holmes.screenOverlay._visible = false;
   scanLineWait++;
   if(scanLineWait > 60)
   {
      scanLineWait = 0;
      addScanLine();
      addScanLine();
      addScanLine();
      holmes.screenOverlay._visible = true;
   }
}
function addScanLine()
{
   scanLine = holmes.attachMovie("ScanLine","scanLine" + holmes.getNextHighestDepth(),holmes.getNextHighestDepth());
   scanLine.vy = Math.random() * 4 + 2;
   scanLine.onEnterFrame = moveScanLine;
}
function moveScanLine()
{
   this._y += this.vy;
   this._alpha = Math.random() * 25 + 5;
   if(this._y > h)
   {
      this.removeMovieClip();
   }
}
_visible = false;
var w = 230;
var h = 140;
var t = 0;
var frequency = 5;
var amp = 0;
var ampDir = 1;
var ampTarget = amp;
var spacing = 20;
var mouthBaseY = 115;
var mouthX = 0;
var mouthY = mouthBaseY;
var mouthOffsetY = -30;
var mouthMaxOffset = 50;
var mouthThickness = 3;
var mouthColor = 5504872;
var browScale = 100;
var browScaleTarget = 100;
var screenLineFlag = false;
var screenLineWait = 0;
var talking = false;
var talkingT = 0;
var scanLineWait = 0;
var isPlayer = true;
var coordinates = new Object();
var talkHeight = 20;
var redFilters = filterRef.filters;
filterRef._visible = false;
holmes.createEmptyMovieClip("mouth",1);
holmes.screenOverlay.swapDepths(2);
