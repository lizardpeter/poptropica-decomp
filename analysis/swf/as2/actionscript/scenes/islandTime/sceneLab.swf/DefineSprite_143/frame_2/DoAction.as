this.onEnterFrame = function()
{
   movement();
   hitTests();
   if(this.pushRight)
   {
      plugGlow.play();
      _parent.startMachine();
      this.speed = 0;
      groundClip.speed = 0;
      delete this.onEnterFrame;
   }
};
