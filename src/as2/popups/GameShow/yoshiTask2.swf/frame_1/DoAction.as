function initChars()
{
   char1.createNPC(0, 0, 0, 0, "specific", 1, "null", 16769649, 5987163, "open", 14, 1, "pRooster2", 1, "pRooster2", 1, "pRooster2", 1, 1, 1);
   char1.avatar.nextFrame();
   char1.avatar.setLook(_root.camera.scene.char.avatar.getLook().split(","));
   char1.avatar.setParts();
   nextFrame();
}
stop();
_root.useArrow();
char1 = egg.char;
char1._visible = false;
bg._visible = false;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      char1.loadMovie("char.swf");
      onEnterFrame = function()
      {
         if(char1.loadingFinished)
         {
            delete onEnterFrame;
            initChars();
         }
      };
   }
};
