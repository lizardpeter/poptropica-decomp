function createModel()
{
   outfit.balloonCard = true;
   outfit.model.createBackPlayer();
   createEmptyMovieClip("charWait", 1000);
   charWait.onEnterFrame = function()
   {
      if(!char.avatar.checkSpecialAbility("ballooned"))
      {
         outfit.model.hideBalloon();
         outfit.model.showBalloon(balloonFrame);
      }
      this.onEnterFrame = function()
      {
         if(outfit.modelBalloon.r)
         {
            outfit.modelBalloon.shape.gotoAndStop(balloonFrame);
            outfit.modelBalloon._x -= 12;
            outfit.modelBalloon._y += 35;
            outfit.modelBalloon.r = 100;
            recolorBitmapChar();
            waitForBitmap = false;
            delete this.onEnterFrame;
         }
      };
   };
}
function cardFunction()
{
   recolorBitmapChar();
   btnTurnOff._visible = false;
   btnUse._visible = true;
}
char = _root.camera.scene.char;
waitForBitmap = true;
var glow = new flash.filters.GlowFilter(16777215, 1, 8, 8, 4, 1);
btnTurnOff._visible = false;
if(char.avatar.checkSpecialAbility("ballooned") && char.balloon.balloonFrame == "shrinkray")
{
   btnUse._visible = false;
   btnTurnOff._visible = true;
}
var balloonFrame = "shrinkray";
btnUse.onRelease = function()
{
   var _loc2_ = new Array();
   _loc2_.push(balloonFrame);
   char.avatar.addSpecialAbility("ballooned", _loc2_);
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
btnTurnOff.onRelease = function()
{
   char.avatar.removeSpecialAbility("ballooned");
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
