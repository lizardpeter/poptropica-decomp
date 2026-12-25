function setHand()
{
   wrench._visible = false;
   dial.onRelease = function()
   {
      showBubble(1);
      dial.t = 0;
      dial.mag = 4;
      dial.onEnterFrame = function()
      {
         this.t += 0.8;
         this._rotation = this.mag * Math.sin(this.t);
         this.mag *= 0.9;
      };
   };
}
function setWrench()
{
   wrench.onEnterFrame = moveWrench;
   dial.onRelease = function()
   {
      takeClick._visible = true;
      turning = true;
   };
}
function setTurned()
{
   dial._rotation = 115;
   takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         delete onEnterFrame;
         if(_root.camera.scene.canCallWhale)
         {
            startGadget();
         }
         else
         {
            _root.manualSay(_root.char, "The dial is set, but I don't\nthink it's a good idea to call\nthe white whale right now.");
            _root.closePopup();
         }
      }
   };
}
function startGadget()
{
   gadget.switches.play();
   wait = 0;
   t = 0;
   shakeMag = 0;
   numWaveSounds = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 20)
      {
         wait = 0;
         addWaveSound();
         shakeMag = 1;
      }
      t += 1.5707963267948966;
      gadget._rotation = shakeMag * Math.sin(t);
      if(shakeMag > 0)
      {
         shakeMag -= 0.05;
      }
   };
}
function addWaveSound()
{
   numWaveSounds++;
   waveSound = attachMovie("WaveSound", "waveSound" + numWaveSounds, numWaveSounds);
   waveSound._x = 112;
   waveSound._y = 168;
   waveSound.onEnterFrame = moveWaveSound;
   if(numWaveSounds > 10)
   {
      delete onEnterFrame;
      _root.camera.scene.callWhale();
      _root.closePopup();
   }
}
function moveWaveSound()
{
   this._xscale = this._yscale += 5;
   this._alpha -= 1;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function moveWrench()
{
   if(turned)
   {
      this.targetX = 320;
      this.targetY = 700;
   }
   else if(turning)
   {
      this.targetX = dial._x;
      this.targetY = dial._y;
      this._rotation += 1;
      dial._rotation += 1;
      if(dial._rotation >= 115)
      {
         turned = true;
         setTurned();
         _root.avatar.completeEvent("shipwreck_usedWrench");
      }
   }
   else
   {
      this.targetX = _xmouse;
      this.targetY = _ymouse;
   }
   this._x += (this.targetX - this._x) / 6;
   this._y += (this.targetY - this._y) / 6;
}
function showBubble(frameNum)
{
   bubble.gotoAndStop(frameNum);
   bubble._xscale = bubble._yscale = 0;
   bubble._visible = true;
   bubble.onEnterFrame = growBubble;
}
function growBubble()
{
   this._xscale = this._yscale += (100 - this._xscale) / 4;
}
bubble._visible = false;
wrenchNum = 400;
dial.onRollOver = _root.useArrow;
dial.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
takeClick._visible = false;
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
if(_root.avatar.checkEvent("shipwreck_usedWrench"))
{
   setTurned();
}
else if(_root.avatar.checkItem(wrenchNum))
{
   setWrench();
}
else
{
   setHand();
}
