function loadChar()
{
   var _loc2_ = new MovieClipLoader();
   _loc2_.loadClip("char.swf", mc);
   onEnterFrame = function()
   {
      if(mc.loadingFinished)
      {
         delete this.onEnterFrame;
         initChar();
      }
   };
}
function initChar()
{
   mc.createNPC(0, 0, 0, 0, "specific", 1, null, 14267522, 3416598, "open", "shadyCop", "shadyCop", "shadyCop", 1, "shadyCop", "shadyCop", 1, 1, "shadyCop", "shadyCop");
   mc.avatar.nextFrame();
   delete mc.onPress;
   delete mc.onRollOver;
   waitOneFrame();
}
function waitOneFrame()
{
   if(playerHasTimecard)
   {
      talking.showSay("I'll try looking\nduring the time the\nsecurity guard was out.");
   }
   else
   {
      talking.showSay("I guess I'll just start\nplaying from midnight.");
   }
   sayFunction = function()
   {
      delete sayFunction;
      playVideo();
   };
}
function playVideo()
{
   clock.onEnterFrame = runClock;
   if(playerHasTimecard)
   {
      mc.i = 0;
      mc.onEnterFrame = animateCharacter;
      mc.avatar.gotoAndPlay("walkStart");
   }
}
function animateCharacter()
{
   if(this.i == 0)
   {
      this._x -= 2;
      if(this._x < 246)
      {
         this.i = 1;
         this.avatar.stop();
      }
   }
   else if(this.i == 1)
   {
      this.i = 2;
      delete clock.onEnterFrame;
   }
   else if(this.i == 2)
   {
      delete this.onEnterFrame;
      tellUserToPrintScreen();
   }
}
function tellUserToPrintScreen()
{
   pausedClip.play();
   talking.showSay("There's the thief!\nIt's the guy who told me\nto protect the painting!");
   sayFunction = function()
   {
      delete sayFunction;
      talking.showSay("I should take a screen\nprint of this.");
      printBtn.onRelease = printScreen;
      printBtn.enabled = true;
      printBtn.onRollOver = _root.useArrow;
   };
}
function printScreen()
{
   _root.popupBack._visible = false;
   _root.camera.scene.completeScreenPrint();
}
function runClock()
{
   var _loc2_ = undefined;
   var _loc7_ = undefined;
   var _loc3_ = undefined;
   var _loc5_ = undefined;
   var _loc4_ = undefined;
   var _loc6_ = undefined;
   var _loc1_ = undefined;
   gameTime += 31.25;
   _loc4_ = Math.floor(gameTime / 3600000) % 24;
   _loc3_ = Math.floor(gameTime / 60000) % 60;
   _loc2_ = Math.floor(gameTime / 1000) % 60;
   _loc1_ = Math.floor(gameTime) % 1000;
   if(_loc4_ < 10)
   {
      _loc6_ = "0" + _loc4_;
   }
   else
   {
      _loc6_ = "" + _loc4_;
   }
   if(_loc3_ < 10)
   {
      _loc5_ = "0" + _loc3_;
   }
   else
   {
      _loc5_ = "" + _loc3_;
   }
   if(_loc2_ < 10)
   {
      _loc7_ = "0" + _loc2_;
   }
   else
   {
      _loc7_ = "" + _loc2_;
   }
   if(_loc1_ < 10)
   {
      mms = "00" + _loc1_;
   }
   else if(_loc1_ < 100)
   {
      mms = "0" + _loc1_;
   }
   else
   {
      mms = "" + _loc1_;
   }
   clockText.text = "" + _loc6_ + ":" + _loc5_ + ":" + _loc7_ + "." + mms;
   displayMessage();
}
function displayTooLongMessage()
{
   if(gameTime > endSecond * 1000)
   {
      pausedClip.play();
      talking.showSay("There are hours and hours\nof video! I need to know\nwhat time to look at.");
      displayMessage = null;
      delete clock.onEnterFrame;
      sayFunction = function()
      {
         delete sayFunction;
         _root.popupBack.btnClose.onRelease();
      };
   }
}
var playerHasTimecard = _root.char.avatar.checkItem(134);
var startHour;
var endSecond;
var displayMessage;
printBtn.enabled = false;
_root.popupBack.bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
_root.popupBack.btnClose.onRollOver = _root.useArrow;
if(playerHasTimecard)
{
   startHour = 4;
}
else
{
   startHour = 0;
   endSecond = 10;
   displayMessage = displayTooLongMessage;
}
var gameTime = startHour * 60 * 60 * 1000;
loadChar();
