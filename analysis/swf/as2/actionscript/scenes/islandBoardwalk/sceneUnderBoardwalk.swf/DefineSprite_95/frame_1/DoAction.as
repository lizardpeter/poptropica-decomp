function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandBoardwalk/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandBoardwalk/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("WimpyLoadCheck",getNextHighestDepth());
   WimpyLoadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < charList.length)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changeWimpyMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changeWimpyEyes(this,this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initWimpyChars();
         this.removeMovieClip();
      }
   };
}
function changeWimpyAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar,"avatar",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changeWimpyMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth,"mouth",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changeWimpyEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes,"eyes",_loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([VillainTeen1,VillainTeen2,Rowley,MrJefferson,MrsJefferson,Greg]);
}
function initWimpyChars()
{
   VillainTeen1.createNPC(0,0,0,0);
   VillainTeen1.avatar.nextFrame();
   VillainTeen2.createNPC(0,0,0,0);
   VillainTeen2.avatar.nextFrame();
   Rowley.createNPC(0,0,0,0);
   Rowley.avatar.nextFrame();
   Greg.createNPC(0,0,0,0);
   Greg.avatar.nextFrame();
   MrJefferson.createNPC(0,0,0,0);
   MrJefferson.avatar.nextFrame();
   MrsJefferson.createNPC(0,0,0,0);
   MrsJefferson.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   VillainTeen1.avatar.hand.gotoAndStop(2);
   crab._visible = false;
   dollar._visible = false;
   if(char.avatar.checkItem(medallionNum))
   {
      MrsJefferson._visible = false;
      delete MrsJefferson.onPress;
      delete MrsJefferson.onRollOver;
      delete MrsJefferson.onEnterFrame;
      MrJefferson._visible = false;
      delete MrJefferson.onPress;
      delete MrJefferson.onRollOver;
      delete MrJefferson.onEnterFrame;
      VillainTeen1._visible = false;
      delete VillainTeen1.onPress;
      delete VillainTeen1.onRollOver;
      delete VillainTeen1.onEnterFrame;
      VillainTeen2._visible = false;
      delete VillainTeen2.onPress;
      delete VillainTeen2.onRollOver;
      delete VillainTeen2.onEnterFrame;
      Rowley._visible = false;
      delete Rowley.onPress;
      delete Rowley.onRollOver;
      delete Rowley.onEnterFrame;
      Greg._visible = false;
      delete Greg.onPress;
      delete Greg.onRollOver;
      delete Greg.onEnterFrame;
      VillainTeen1._visible = false;
   }
   else if(!char.avatar.checkEvent("boardwalk_sawBill"))
   {
      VillainTeen1._visible = false;
      delete VillainTeen1.onPress;
      delete VillainTeen1.onRollOver;
      delete VillainTeen1.onEnterFrame;
      VillainTeen2._visible = false;
      delete VillainTeen2.onPress;
      delete VillainTeen2.onRollOver;
      delete VillainTeen2.onEnterFrame;
      MrsJefferson._visible = false;
      delete MrsJefferson.onPress;
      delete MrsJefferson.onRollOver;
      delete MrsJefferson.onEnterFrame;
      MrJefferson._visible = false;
      delete MrJefferson.onPress;
      delete MrJefferson.onRollOver;
      delete MrJefferson.onEnterFrame;
      VillainTeen1._visible = false;
      Rowley._visible = false;
      delete Rowley.onPress;
      delete Rowley.onRollOver;
      delete Rowley.onEnterFrame;
      Greg._visible = false;
      delete Greg.onPress;
      delete Greg.onRollOver;
      delete Greg.onEnterFrame;
      VillainTeen1._visible = false;
   }
   else if(!char.avatar.checkEvent("boardwalk_crabGotBill"))
   {
      Rowley._visible = false;
      delete Rowley.onPress;
      delete Rowley.onRollOver;
      delete Rowley.onEnterFrame;
      Greg._visible = false;
      delete Greg.onPress;
      delete Greg.onRollOver;
      delete Greg.onEnterFrame;
      setStart();
   }
   else
   {
      setFinalConfrontation();
   }
}
function init2()
{
}
function setStart()
{
   VillainTeen1._xscale = -100;
   VillainTeen1.interaction = "phrase";
   VillainTeen2.interaction = "phrase";
   delete VillainTeen1.onRollOver;
   delete VillainTeen1.onPress;
   delete VillainTeen2.onRollOver;
   delete VillainTeen2.onPress;
   VillainTeen1.canRun = true;
   VillainTeen2.canRun = true;
   _root.takeClick._visible = true;
   _root.manualSay(VillainTeen1,"Run, dude!");
   VillainTeen1.sayFunction = function()
   {
      VillainTeen1.clickClipTarget(teenTarget);
      VillainTeen2.clickClipTarget(teenTarget);
      VillainTeen1.reachedTargetFunction = function()
      {
         _root.takeClick._visible = false;
      };
   };
}
function setFinalConfrontation()
{
   crab._visible = true;
   dollar._visible = true;
   VillainTeen1.avatar.hand.gotoAndStop(1);
   VillainTeen1._xscale = -100;
   VillainTeen1.interaction = "phrase";
   VillainTeen2.interaction = "phrase";
   delete VillainTeen1.onRollOver;
   delete VillainTeen1.onPress;
   delete VillainTeen2.onRollOver;
   delete VillainTeen2.onPress;
   VillainTeen1.canRun = true;
   VillainTeen2.canRun = true;
   Rowley._visible = false;
   Rowley.interaction = "phrase";
   Rowley.talkyText = "Big kids are a pain.";
   Greg.interaction = "phrase";
   Greg.talkyText = "Thanks for helping me.";
   MrJefferson.interaction = "phrase";
   MrsJefferson.interaction = "phrase";
   MrJefferson.talkyText = "You can never\nbe too careful.";
   MrsJefferson.talkyText = "What a nice day...";
   _root.takeClick._visible = true;
   _root.manualSay(VillainTeen1,"Let’s get out of here!");
   VillainTeen1.sayFunction = function()
   {
      panChar = VillainTeen1;
      char.clickClipTarget(finalCharTarget);
      Greg.clickClipTarget(gregTarget);
      VillainTeen1.clickClipTarget(teenTarget);
      VillainTeen2.clickClipTarget(teenTarget);
      Greg.reachedTargetFunction = function()
      {
         dollar.play();
         stopCrab = true;
      };
   };
}
function grabDollar()
{
   Greg.action("dollar");
}
function releaseDollar()
{
   Greg.avatar.hand.gotoAndStop(2);
   Greg.charState = null;
   Rowley._visible = true;
   panChar = finalCharTarget;
   finalCharTarget.onEnterFrame = function()
   {
      this._x++;
   };
   MrJefferson.clickClipTarget(mrTarget);
   MrsJefferson.clickClipTarget(mrsTarget);
   MrJefferson.reachedTargetFunction = function()
   {
      Greg._xscale = -100;
      char._xscale = -100;
      _root.manualSay(MrJefferson,"Where have you boys\nbeen all this time?");
      MrJefferson.sayFunction = function()
      {
         _root.manualSay(MrsJefferson,"It’s Rowley’s bath\nnight tonight!");
         MrsJefferson.sayFunction = function()
         {
            panChar = char;
            _root.manualSay(Greg,"Wow, thanks for helping\nme out.");
            Greg.sayFunction = function()
            {
               _root.manualSay(Greg,"Here, take this in return.");
               Greg.sayFunction = function()
               {
                  char.avatar.getItem(medallionNum);
                  _root.pickedItem = medallionNum;
                  _root.popup("congratsBonus.swf",true);
                  _root.takeClick._visible = false;
                  delete this.sayFunction;
               };
            };
            delete this.sayFunction;
         };
      };
   };
}
function startBonusQuest()
{
   char.loadScene("Arcade",2010,552);
}
function useMetalDetector()
{
   _root.manualSay(char,"There\'s no reason to use\nthe metal detector here.");
}
function getToken()
{
   _root.closePopup();
   char.action("place");
   sharedContent.addToken();
}
baseGround = 515;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Under Boardwalk";
roomNo = 656;
sunblockNum = 450;
suntanLotionNum = 451;
keychainNum = 452;
popcornNum = 453;
keysNum = 454;
flipFlopsNum = 455;
frisbeeNum = 456;
fakeVomitNum = 457;
fishSticksNum = 458;
rabbitFootNum = 459;
prize1Num = 460;
prize2Num = 461;
prize3Num = 462;
prize4Num = 463;
prize5Num = 464;
jumboPrizeNum = 465;
helicopterNum = 466;
metalDetectorNum = 467;
medallionNum = 1028;
var searchingUnderUmbrella = false;
var stopCrab = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
