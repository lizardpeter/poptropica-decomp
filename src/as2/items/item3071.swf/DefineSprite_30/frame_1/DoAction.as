function createModel()
{
   outfit.model.createBackPlayer();
   createEmptyMovieClip("charWait", 1000);
   charWait.onEnterFrame = function()
   {
      if(frameWait <= 0 && outfit.model.avatar.partsLoading <= 0)
      {
         c = outfit.model;
         c.flames._visible = false;
         c.avatar.removeAllSpecialAbilities();
         c.bobbleHead();
         c._xscale = -200;
         c._yscale = 200;
         c._x -= 15;
         c._y += 100;
         c.avatar.body._visible = c.avatar.hand1._visible = c.avatar.hand2._visible = c.avatar.arm1._visible = c.avatar.arm2._visible = c.avatar.leg1._visible = c.avatar.leg2._visible = c.avatar.foot1._visible = c.avatar.foot2._visible = c.avatar.pack._visible = c.avatar.item._visible = false;
         delete this.onEnterFrame;
         this.head = c.avatar.head;
         this.head.t = 0;
         this.head.by = this.head._y;
         this.head.onEnterFrame = function()
         {
            this.t += 0.5;
            this._y = this.by + 10 * Math.sin(this.t);
         };
      }
      else
      {
         frameWait--;
      }
   };
}
char = _root.camera.scene.char;
btnTurnOff._visible = false;
if(char.avatar.checkSpecialAbility("bobbled"))
{
   btnUse._visible = false;
   btnTurnOff._visible = true;
}
var frameWait = 0;
btnUse.onRelease = function()
{
   char.avatar.addSpecialAbility("bobbled", 0);
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   char.action("pop");
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
btnTurnOff.onRelease = function()
{
   char.avatar.removeSpecialAbility("bobbled");
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
