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
   loadWimpyChars([SunbathingLady,HairyMan,DetectorGuy,PhotoWorker]);
}
function initWimpyChars()
{
   SunbathingLady.createNPC(0,0,0,0);
   SunbathingLady.avatar.nextFrame();
   SunbathingLady._xscale = -100;
   HairyMan.createNPC(0,0,0,0);
   HairyMan.avatar.nextFrame();
   HairyMan._xscale = -100;
   PhotoWorker.createNPC(0,0,0,0);
   PhotoWorker.avatar.nextFrame();
   PhotoWorker._xscale = -100;
   DetectorGuy.createNPC(160,20,0,0);
   DetectorGuy.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   setupCrab();
   initialBoardwalkDepth = boardwalk.getDepth();
   if(!char.avatar.checkEvent("boardwalk_wentToBeach"))
   {
      char.avatar.completeEvent("boardwalk_wentToBeach");
   }
   if(char.avatar.checkEvent("boardwalk_sunbatherLeft"))
   {
      ladyIsGone = true;
      SunbathingLady._visible = false;
      delete SunbathingLady.onRollOver;
      delete SunbathingLady.onPress;
   }
   else
   {
      SunbathingLady.interaction = "phrase";
      SunbathingLady.talkyText = "Go away. You’re as\nannoying as those\npesky seagulls!";
   }
   if(!char.avatar.checkItem(suntanLotionNum))
   {
      HairyMan.interaction = "chat";
      HairyMan.q1 = "How\'s it going?";
      HairyMan.a1 = "Not so great right now.";
      HairyMan.q2 = "What\'s the matter?";
      HairyMan.a2 = "This suntan lotion isn\'t\nstrong enough and now\nI\'ve got a sun burn.";
      HairyMan.q3 = "Is there anything\nI can do to help?";
      HairyMan.a3 = "Not unless you\'ve\ngot something stronger.";
      HairyMan.avatar.lotion.gotoAndStop(2);
   }
   else
   {
      setHairyManHasSunblock();
   }
   if(!char.avatar.checkItem(metalDetectorNum))
   {
      DetectorGuy.interaction = "chat";
      DetectorGuy.q1 = "What is that?";
      DetectorGuy.a1 = "It\'s a metal detector.";
      DetectorGuy.q2 = "What are you looking for?";
      DetectorGuy.a2 = "You can find all\nkinds of lost change\nin the sand.";
      DetectorGuy.q3 = "Have you found anything?";
      DetectorGuy.a3 = "I\'m really just looking\nfor something I lost.";
   }
   else
   {
      changeWimpyAvatar(DetectorGuy,"AvatarNormal");
      DetectorGuy.interaction = "phrase";
      DetectorGuy.talkyText = "Thanks again, friend.";
   }
   if(!char.avatar.checkItem(sunblockNum) && !char.avatar.checkItem(suntanLotionNum))
   {
      PhotoWorker.interaction = "chat";
      PhotoWorker.q1 = "What are you\nselling here?";
      PhotoWorker.a1 = "Read the sign, friend.";
      PhotoWorker.q2 = "I\'d like to\ntake my picture.";
      PhotoWorker.a2 = "Sure, that will be 5 bucks.";
      PhotoWorker.q3 = "I don\'t have\nany money.";
      PhotoWorker.a3 = "Well, you seem nice...";
      PhotoWorker.askFunction3 = function()
      {
         _root.takeClick._visible = true;
         PhotoWorker.sayFunction = function()
         {
            char.clickClipTarget(picTarget);
            picTarget.targetFunction = function()
            {
               char.avatar.completeEvent("boardwalk_tookPicture");
               getSunblock();
               _root.takeClick._visible = false;
            };
            delete this.chatFunction3;
         };
      };
   }
   else
   {
      PhotoWorker.interaction = "phrase";
      PhotoWorker.talkyText = "Didn\'t you already\ncome by here?";
   }
   if(!char.avatar.checkEvent("boardwalk_sawBill"))
   {
      seagull._visible = false;
   }
   else if(!char.avatar.checkItem(keychainNum) && !char.avatar.checkItem(metalDetectorNum))
   {
      startSeagull();
   }
   else
   {
      seagull._visible = false;
   }
   boardwalk.onEnterFrame = boardwalkEF;
}
function init2()
{
}
function getSunblock()
{
   _root.manualSay(PhotoWorker,"Here, have some sunblock,\nit will keep the sun from\nburning you up out here.");
   PhotoWorker.sayFunction = function()
   {
      char.avatar.getItem(sunblockNum);
      _root.pickedItem = sunblockNum;
      _root.popup("getcard.swf");
      PhotoWorker.interaction = "phrase";
      PhotoWorker.talkyText = "Didn\'t you already\ncome by here?";
      delete this.sayFunction;
   };
}
function boardwalkEF()
{
   if(char._y > 370 && char._x < 235)
   {
      if(char.getDepth() > this.getDepth())
      {
         this.swapDepths(char.getDepth() + 1);
      }
   }
   else if(char._x > 235 || char.currentHit == plat1 || char.currentHit == plat2 || char.currentHit == plat3 || char.currentHit == plat4 || char.currentHit == plat5 || char.currentHit == plat6)
   {
      if(boardwalk.getDepth() != initialBoardwalkDepth)
      {
         boardwalk.swapDepths(initialBoardwalkDepth);
      }
   }
}
function setHairyManHasSunblock()
{
   HairyMan.interaction = "phrase";
   HairyMan.talkyText = "Thanks. Now can you\nput some sunblock\non my back?";
   HairyMan.sayFunction = function()
   {
      delete this.sayFunction;
      HairyMan.onPress = function()
      {
         char.clickClipTarget(backPatTarget);
      };
      HairyMan.onPress();
   };
   HairyMan.avatar.lotion.gotoAndStop(1);
   backPatTarget.targetFunction = function()
   {
      char.speed = 0;
      char._x = this._x;
      char._xscale = - char.charScale;
      char.action("backpat");
   };
}
function endBackPat()
{
   _root.manualSay(HairyMan,"Thanks, that should help.");
}
function useSunblock()
{
   if(!char.avatar.checkItem(suntanLotionNum))
   {
      if(Math.abs(HairyMan._x - char._x) < 300)
      {
         _root.closePopup();
         _root.takeClick._visible = true;
         HairyMan.onPress();
         HairyMan.interaction = "none";
         HairyMan.targetFunction = function()
         {
            _root.pickedItem = sunblockNum;
            _root.giveTarget = HairyMan;
            _root.popup("givecard.swf");
            HairyMan.giveFunction = function()
            {
               _root.popupClose.btnClose.onRelease();
               _root.manualSay(HairyMan,"Thanks a lot. Here, take\nthis suntan lotion. It was\ntoo oily for me anyway.");
               HairyMan.sayFunction = function()
               {
                  char.avatar.deleteItem(sunblockNum);
                  setHairyManHasSunblock();
                  char.avatar.getItem(suntanLotionNum);
                  _root.pickedItem = suntanLotionNum;
                  _root.popup("getcard.swf");
                  _root.takeClick._visible = false;
               };
            };
            delete this.targetFunction;
         };
      }
      else if(Math.abs(SunbathingLady._x - char._x) < 300)
      {
         _root.manualSay(SunbathingLady,"Don\'t even think\nabout it!");
      }
      else
      {
         _root.manualSay(char,"I don\'t think\nI\'ll need it.");
      }
   }
}
function useSuntanLotion()
{
   if(Math.abs(SunbathingLady._x - char._x) < 300)
   {
      _root.manualSay(SunbathingLady,"Don\'t even think\nabout it!");
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to use\nthe suntan lotion here.");
   }
}
function useMetalDetector()
{
   if(char.currentHit == beach1 || char.currentHit == beach2)
   {
      currBeachPos = Math.floor(char._x - 1154) / (beach1._width + beach2._width);
      if(!ladyIsGone)
      {
         if(Math.abs(SunbathingLady._x - char._x) < 100)
         {
            _root.manualSay(SunbathingLady,"Hey! Watch it!");
         }
         else
         {
            _root.popup("Boardwalk/searchTheSand.swf",true,true);
            _root.closePopupFunction = repositionChar;
         }
      }
      else
      {
         if(!char.avatar.checkEvent("boardwalk_foundKeys"))
         {
            lookingForKeys = true;
         }
         else
         {
            lookingForKeys = false;
         }
         _root.popup("Boardwalk/searchTheSand.swf",true,true);
         _root.closePopupFunction = repositionChar;
      }
   }
   else
   {
      _root.manualSay(char,"I could use this\nto search for metal\nin the sand.");
   }
}
function repositionChar()
{
   char._x = 1154 + currCharPos * (beach1._width + beach2._width);
   delete _root.closePopupFunction;
}
function setCharPos(p)
{
   currCharPos = p;
}
function annoySunbather()
{
   setCharPos(0.4);
   char._xscale = 100;
   _root.closePopup();
   _root.manualSay(SunbathingLady,"Hey! Watch it!");
}
function useKeychain()
{
   if(Math.abs(DetectorGuy._x - char._x) < 300)
   {
      _root.closePopup();
      _root.takeClick._visible = true;
      DetectorGuy.onPress();
      DetectorGuy.interaction = "none";
      DetectorGuy.targetFunction = function()
      {
         _root.pickedItem = keychainNum;
         _root.giveTarget = DetectorGuy;
         _root.popup("givecard.swf");
         DetectorGuy.giveFunction = function()
         {
            _root.popupClose.btnClose.onRelease();
            _root.manualSay(DetectorGuy,"I’ve been looking for this\nall day! Guess I won’t be needing\nmy metal detector anymore.");
            DetectorGuy.sayFunction = function()
            {
               changeWimpyAvatar(DetectorGuy,"AvatarNormal");
               char.avatar.deleteItem(keychainNum);
               DetectorGuy.interaction = "phrase";
               DetectorGuy.talkyText = "Thanks again, friend.";
               char.avatar.getItem(metalDetectorNum);
               _root.pickedItem = metalDetectorNum;
               _root.popup("getcard.swf");
               _root.takeClick._visible = false;
               delete this.sayFunction;
            };
         };
         delete this.targetFunction;
      };
   }
   else
   {
      _root.manualSay(char,"There\'s no reason to use\nthe keychain here.");
   }
}
function setupCrab()
{
   crabOut();
}
function endPinch()
{
   _root.showSound("ouch",char._x,char._y - 50);
   char.action("cry");
   _root.takeClick._visible = false;
   crabOut();
}
function crabSit()
{
   crab.gotoAndPlay("stand");
   var wait = 0;
   var waitTarg = randRange(120,240);
   crab.onEnterFrame = function()
   {
      wait++;
      if(wait > waitTarg)
      {
         crabOut();
      }
   };
   crab.onRollOver = _root.useArrow;
   crab.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(crabTarget);
      crabTarget.targetFunction = function()
      {
         char.action("place");
         crab.gotoAndPlay("pinch");
      };
      delete crab.onEnterFrame;
   };
}
function crabOut()
{
   crab.gotoAndPlay("walk");
   crab.onEnterFrame = function()
   {
      if(crab._x < 2890)
      {
         this._y += 1;
         this._x += 2;
      }
      else
      {
         crabIn();
      }
   };
   delete crab.onRollOver;
   delete crab.onRelease;
}
function crabIn()
{
   var wait = 0;
   var waitTarg = randRange(20,60);
   crab.onEnterFrame = function()
   {
      wait++;
      if(wait > waitTarg)
      {
         if(crab._x > 2710)
         {
            crab._y -= 1;
            crab._x -= 2;
         }
         else
         {
            crabSit();
         }
      }
   };
}
function startSeagull()
{
   var pAngle = 0;
   var pSpeed = 0.03;
   var pRange = 400;
   var startX = seagull._x;
   var startY = seagull._y;
   var lastX = 0;
   var seagullBackwards = false;
   seagull._visible = true;
   seagull.gotoAndPlay(2);
   seagull.onEnterFrame = function()
   {
      this._x = startX + Math.sin(pAngle) * pRange;
      if(seagullBackwards)
      {
         this._y = startY - Math.cos(pAngle) * (pRange / 3);
      }
      else
      {
         this._y = startY + Math.cos(pAngle) * (pRange / 3);
      }
      pAngle += pSpeed;
      speed = (pRange - this._x) / (pRange * 2);
      if(this._x - lastX < 1)
      {
         this._xscale = -100;
         seagullBackwards = true;
      }
      else
      {
         this._xscale = 100;
         seagullBackwards = false;
      }
      lastX = this._x;
      if(this.hit.hitTest(char.hit))
      {
         seagull.keychain._visible = false;
         char.avatar.getItem(keychainNum);
         _root.pickedItem = keychainNum;
         _root.popup("getcard.swf");
         flyOff();
      }
   };
}
function flyOff()
{
   seagull._xscale = 100;
   var sSpeed = 0;
   var wait = 0;
   seagull.onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         seagull._x += sSpeed;
         seagull._y -= sSpeed;
         if(seagull._y < -200)
         {
            seagull._visible = false;
            delete seagull.onEnterFrame;
         }
         sSpeed += 0.02;
      }
   };
}
function getToken()
{
   _root.closePopup();
   if(!char.avatar.checkEvent("boardwalk_foundKeys"))
   {
      char.avatar.completeEvent("boardwalk_foundKeys");
      char.action("place");
      char.avatar.getItem(keysNum);
      _root.pickedItem = keysNum;
      _root.popup("getcard.swf");
      if(!char.avatar.checkEvent("boardwalk_gotDetectorToken"))
      {
         _root.takeClick._visible = true;
         var wait = 0;
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 120)
            {
               _root.manualSay(char,"This metal detector works\nreally well. I wonder what else\nI can find in the sand.");
               char.sayFunction = function()
               {
                  _root.takeClick._visible = false;
                  delete this.sayFunction;
               };
               delete this.onEnterFrame;
            }
         };
      }
   }
   else
   {
      char.action("place");
      sharedContent.addToken();
   }
}
function checkPopcorn()
{
   if(Math.abs(SunbathingLady._x - char._x) < 300)
   {
      var wait = 0;
      this.onEnterFrame = function()
      {
         wait++;
         if(wait == 60)
         {
            DetectorGuy.clickClipTarget(detectorGuyTarget);
         }
         if(wait > 100)
         {
            sunbathingLadyLeave();
            delete this.onEnterFrame;
         }
      };
   }
}
function sunbathingLadyLeave()
{
   char.avatar.completeEvent("boardwalk_sunbatherLeft");
   ladyIsGone = true;
   SunbathingLady.canRun = true;
   SunbathingLady.clickClipTarget(ladyTarget);
   SunbathingLady.reachedTargetFunction = function()
   {
      SunbathingLady._visible = false;
      delete SunbathingLady.onRollOver;
      delete SunbathingLady.onPress;
   };
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 630;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Beach";
roomNo = 657;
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
var initialBoardwalkDepth;
var ladyIsGone = false;
var currBeachPos = 0;
var currCharPos = 0;
var lookingForKeys = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
