function initChars()
{
   npc.createNPC(0, 0, 0, 0, "specific", 1, norm, 10844212, 4140829, "squint", "leo", "beardShort1", 1, "turbinGuy", 8, "maliGuy2", 1, "scroll");
   npc.avatar.nextFrame();
   npc._xscale *= -1;
   npc.avatar.body._visible = false;
   npc.avatar.hand1._visible = false;
   npc.avatar.hand2._visible = false;
   npc.avatar.arm1._visible = false;
   npc.avatar.arm2._visible = false;
   npc.avatar.foot1._visible = false;
   npc.avatar.foot2._visible = false;
   npc.avatar.leg1._visible = false;
   npc.avatar.leg2._visible = false;
   npc._x = 41;
   npc._y = 526;
   nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
stop();
_root.useArrow();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", npc);
this.onEnterFrame = function()
{
   if(npc.loadingFinished && this._framesloaded > 0)
   {
      delete this.onEnterFrame;
      initChars();
   }
};
