stop();
_root.useArrow();
scene._alpha = 0;
char1 = scene.npc;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
