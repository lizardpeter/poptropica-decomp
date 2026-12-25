function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(!char.avatar.checkEvent("woodland_openedSacredTree"))
   {
      ResetRunes();
      entrance._visible = false;
      door.onRollOver = _root.useArrow;
      door.onRelease = function()
      {
         _root.manualSay(char,"There\'s no way\npast those brambles.");
      };
   }
   else
   {
      door.gotoAndStop("open");
      entrance._visible = true;
   }
}
function init2()
{
}
function ResetRunes()
{
   runeArray = [];
   var _loc3_ = 1;
   while(_loc3_ <= 5)
   {
      com.greensock.TweenLite.to(this["rune" + _loc3_],1,{_alpha:0});
      this["rune" + _loc3_].onRollOver = _root.useArrow;
      this["rune" + _loc3_].onRelease = function()
      {
         char.clickClipTarget(this);
      };
      this["rune" + _loc3_].num = _loc3_;
      this["rune" + _loc3_].targetFunction = function()
      {
         this._alpha = 100;
         delete this.onRollOver;
         delete this.onRelease;
         ActivateRune(this.num);
      };
      _loc3_ = _loc3_ + 1;
   }
}
function ActivateRune($num)
{
   runeArray.push($num);
   _root.trc(runeArray);
   var _loc3_;
   var _loc4_;
   var _loc2_;
   if(runeArray.length >= 5)
   {
      _loc3_ = [1,2,3,4,5];
      _loc4_ = true;
      _loc2_ = 0;
      while(_loc2_ < runeArray.length)
      {
         if(runeArray[_loc2_] != _loc3_[_loc2_])
         {
            _root.trc("checking " + runeArray[_loc2_] + ":" + _loc3_[_loc2_]);
            _loc4_ = false;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc4_ == true)
      {
         OpenDoor();
      }
      else
      {
         ResetRunes();
         _root.manualSay(char,"Perhaps that is not\nthe right order...");
      }
   }
}
function OpenDoor()
{
   _root.takeClick._visible = true;
   panChar = door;
   door.play();
   entrance._visible = true;
   delete door.onRollOver;
   delete door.onRelease;
}
function FinishOpening()
{
   if(!char.avatar.checkEvent("woodland_openedSacredTree"))
   {
      char.avatar.completeEvent("woodland_openedSacredTree");
      _root.takeClick._visible = false;
      panChar = char;
      _root.manualSay(char,"A passageway!");
   }
}
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
baseGround = 803;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "SacredTree";
roomNo = 627;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var runeArray;
