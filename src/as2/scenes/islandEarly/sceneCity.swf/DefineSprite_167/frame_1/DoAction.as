function init()
{
   char.avatar.hideObtainedItems();
   curBalloon = cart.balloon1.balloon;
   curBalloon.colorNum = char.avatar.FunBrain_so.data.skinColor;
   curBalloon.balloonColor = curBalloon.colorNum;
   setColor = new Color(curBalloon.shape);
   setColor.setRGB(curBalloon.balloonColor);
   curBalloon.onPress = function()
   {
      char.changeSkinColor(this.balloonColor);
      saveChangedLook();
   };
   curBalloon.onRollOver = _root.useArrow;
   setBalloonColors();
   trace("checking for hidden button : " + _root.char.avatar.checkItem(3121));
   if(!_root.char.avatar.checkItem(3121))
   {
      trace("enabling hidden button : " + hiddenButton);
      hiddenButton.onRollOver = _root.useArrow;
      hiddenButton.onPress = function()
      {
         if(!_root.char.avatar.checkItem(3121))
         {
            _root.char.avatar.getItem(3121);
            _root.pickedItem = 3121;
            _root.popup("getcard.swf");
            _root.trackCampaign("HiddenItem", "ItemCollected", "Hypnotic");
            delete hiddenButton.onRollOver;
            delete hiddenButton.onPress;
         }
      };
   }
}
function setBalloonColors()
{
   usedColors = [char.avatar.FunBrain_so.data.skinColor];
   for(i = 2; i <= 5; i++)
   {
      curBalloon = cart["balloon" + i].balloon;
      curBalloon.colorNum = Math.floor(Math.random() * char.avatar.colors.length);
      curBalloon.balloonColor = char.avatar.colors[curBalloon.colorNum];
      if(curBalloon.balloonColor == usedColors[0] || curBalloon.balloonColor == usedColors[1] || curBalloon.balloonColor == usedColors[2] || curBalloon.balloonColor == usedColors[3] || curBalloon.balloonColor == usedColors[4])
      {
         setBalloonColors();
         break;
      }
      setColor = new Color(curBalloon.shape);
      setColor.setRGB(curBalloon.balloonColor);
      usedColors.push(curBalloon.balloonColor);
      curBalloon.onPress = function()
      {
         char.changeSkinColor(this.balloonColor);
         saveChangedLook();
      };
      curBalloon.onRollOver = _root.useArrow;
   }
}
function saveChangedLook()
{
   if(!char.avatar.FunBrain_so.data.Registred)
   {
      return;
   }
   var _loc2_ = new LoadVars();
   var _loc3_ = new LoadVars();
   _loc3_.onLoad = function()
   {
   };
   _loc2_.login = char.avatar.loadLogin();
   _loc2_.pass = char.avatar.FunBrain_so.data.password;
   _loc2_.look = char.avatar.loadLook();
   _loc2_.sendAndLoad(_root.getPrefix() + "/change_look.php", _loc3_, "POST");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(1000, 0, 0, 0, "specific", 1, null, 16764057, 5917488, "open", 1, "shadow1", "explorer", "explorer", "explorer", "explorer", "explorer", 1);
   char1.avatar.nextFrame();
   char2.createNPC(800, 0, 0, 0, "specific", 1, null, 6697728, 0, "squint", 15, 1, 1, "skater", "skater", "skater", 1, "skater");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 14193168, 14193168, "open", "vendor", "shadow1", 1, "vendor", "vendor", 1, 1, 1);
   char3.avatar.nextFrame();
   char3._xscale = -100;
   _root.nextFrame();
}
baseGround = 1572;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3700;
upLimit = 0;
downLimit = 1370;
roomName = "Poptropica Towers";
roomNo = 3;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
