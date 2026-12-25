function initChars()
{
   char.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 4860951, "squint", "drHare", 1, "drHare", 31, "drHare", 1, "drHare", 1, 1, "drHare");
   char.avatar.nextFrame();
   char._xscale *= -1;
   char.avatar.body._visible = false;
   char.avatar.hand1._visible = false;
   char.avatar.hand2._visible = false;
   char.avatar.arm1._visible = false;
   char.avatar.arm2._visible = false;
   char.avatar.foot1._visible = false;
   char.avatar.foot2._visible = false;
   char.avatar.leg1._visible = false;
   char.avatar.leg2._visible = false;
   char.avatar.pack._visible = false;
   char._visible = false;
   char._x = 0;
   char._y = -170;
   nextFrame();
}
stop();
bubble._visible = false;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
this.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
   }
};
