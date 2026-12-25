function changeCloseButton()
{
   _root.savedCloseRelease = _root.popupClose.btnClose.onRelease;
   _root.popupClose.loadMovie("scenes/islandPeanuts/assets/CloseButton.swf");
}
function loadPeanutsChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandPeanuts/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("PeanutsLoadCheck",getNextHighestDepth());
   PeanutsLoadCheck.onEnterFrame = function()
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
                  changePeanutsMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changePeanutsEyes(this,this.curEyes);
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
         initPeanutsChars();
         this.removeMovieClip();
      }
   };
}
function changePeanutsAvatar(clip, newAvatar)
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
function changePeanutsMouth(clip, newMouth)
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
function changePeanutsEyes(clip, newEyes)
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
function makeNight()
{
   if(bd)
   {
      bdVector.nextFrame();
      _root.makeBackdrop();
   }
   if(bg)
   {
      bgVector.nextFrame();
      _root.makeBackground();
   }
   if(fg)
   {
      fgVector.nextFrame();
      _root.makeForeground();
   }
}
function init()
{
   LucyBobs._visible = false;
   if(char.avatar.checkEvent("peanuts_wonPartyGames"))
   {
      makeNight();
      setDone();
   }
   else if(char.avatar.checkEvent("peanuts_turnedNight"))
   {
      makeNight();
      setGames();
   }
   else
   {
      setStart();
   }
}
function init2()
{
   if(char.avatar.FunBrain_so.data.endingPeanutsDream)
   {
      char.avatar.FunBrain_so.data.endingPeanutsDream = false;
      _root.manualSay(char,"Huh... I\'m at the Halloween\nparty. My imagination really\nran away with me!");
   }
}
function setStart()
{
   Snoopy._visible = false;
   CharlieBrown._visible = false;
   Lucy._visible = false;
   Sally._visible = false;
   Schroeder._visible = false;
   PigPen._visible = false;
   Violet.interaction = "phrase";
   Violet.talkyText = "The party doesn\'t start\nuntil tonight. You\'ll need\nan invitation and a costume\nif you want to come.";
   pumpkin._visible = false;
}
function setDone()
{
   Snoopy._visible = false;
   CharlieBrown._visible = false;
   Lucy._visible = false;
   Sally._visible = false;
   PigPen._visible = false;
   Violet._visible = false;
   Schroeder.interaction = "statement";
   char.talkyText = "Does he ever stop playing?";
}
function setGames()
{
   savedPopupBackClose = _root.popupBack.btnClose.onRelease;
   savedPopupFrontClose = _root.popupClose.btnClose.onRelease;
   apples.onRollOver = _root.useArrow;
   apples.onRelease = function()
   {
      Lucy.onPress();
   };
   Lucy._xscale = -100;
   Lucy.interaction = "phrase";
   Lucy.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   Lucy.talkyText = "Let\'s see if\nyou\'re any good at\nbobbing for apples!";
   Lucy.sayFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Peanuts/AppleBobbing.swf",true,true);
      _root.popupClose.btnClose.onRelease = function()
      {
         _root.pointer._visible = true;
         savedPopupFrontClose();
      };
   };
   pumpkin.onRollOver = _root.useArrow;
   pumpkin.onRelease = function()
   {
      Violet.onPress();
   };
   Violet.interaction = "phrase";
   Violet.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   Violet.talkyText = "This jack-o-lantern needs\na face. Charlie Brown\ncan model for us.";
   Violet.sayFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Peanuts/jackoLantern.swf",true,true);
      _root.popupClose.btnClose.onRelease = function()
      {
         winCarvingGame();
      };
   };
   CharlieBrown.interaction = "phrase";
   CharlieBrown.talkyText = "Good grief. How\ndid I let them talk\nme into this?";
   pin.onRollOver = _root.useArrow;
   pin.onRelease = function()
   {
      Sally.onPress();
   };
   Sally._xscale = -100;
   Sally.interaction = "phrase";
   Sally.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   Sally.talkyText = "Let\'s see if you can pin\nthe face on the pumpkin.";
   Sally.sayFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Peanuts/PinThePumpkin.swf",true,true);
      _root.popupClose.btnClose.onRelease = function()
      {
         _root.pointer._visible = true;
         savedPopupFrontClose();
      };
   };
   Schroeder.interaction = "none";
   Schroeder.targetFunction = function()
   {
      _root.takeClick._visible = true;
      _root.manualSay(char,"Mind if I play?");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         _root.popup("Peanuts/PianoGame.swf",true,true);
         _root.popupClose.btnClose.onRelease = function()
         {
            closePianoGame();
         };
      };
   };
   Snoopy.interaction = "statement";
   char.talkyText = "I think Snoopy\nlikes the piano.";
}
function winAppleBobbing()
{
   _root.pointer._visible = true;
   char.avatar.completeEvent("peanuts_wonPartyGame1");
   Lucy.talkyText = "You\'ve already won,\nbut you can play again.";
   _root.takeClick._visible = true;
   Lucy._visible = false;
   LucyBobs._visible = true;
   LucyBobs.play();
   savedPopupFrontClose();
}
function loseAppleBobbing()
{
   _root.pointer._visible = true;
   changePeanutsEyes(Lucy,"EyesAngry");
   changePeanutsMouth(Lucy,"MouthHappy");
   _root.manualSay(Lucy,"3 strikes, you\'re out!\nWant to try again?");
   savedLucySayFunction = Lucy.sayFunction;
   Lucy.sayFunction = function()
   {
      _root.takeClick._visible = false;
      Lucy.sayFunction = savedLucySayFunction;
   };
   savedPopupFrontClose();
}
function finishBobbingAnimation()
{
   LucyBobs._visible = false;
   LucyBobs.gotoAndStop(1);
   Lucy._visible = true;
   Snoopy._x = apples._x;
   changePeanutsEyes(Lucy,"EyesSad");
   changePeanutsMouth(Lucy,"MouthSad");
   _root.manualSay(Lucy,"Blech! My lips\ntouched dog lips!");
   savedLucySayFunction = Lucy.sayFunction;
   Lucy.sayFunction = function()
   {
      _root.takeClick._visible = false;
      Lucy.sayFunction = savedLucySayFunction;
      checkWins();
   };
}
function winCarvingGame()
{
   char.avatar.completeEvent("peanuts_wonPartyGame2");
   _root.manualSay(Violet,"Ha! That looks great!");
   Violet.talkyText = "Want to make another face\nfor the jack-o-lantern?";
   savedVioletSayFunction = Violet.sayFunction;
   _root.takeClick._visible = true;
   Violet.sayFunction = function()
   {
      _root.takeClick._visible = false;
      Violet.sayFunction = savedVioletSayFunction;
   };
   savedPopupFrontClose();
   checkWins();
}
function winPinGame()
{
   _root.pointer._visible = true;
   char.avatar.completeEvent("peanuts_wonPartyGame3");
   Sally.talkyText = "You won fair and square,\nbut you can play again.";
   _root.manualSay(Sally,"Wow, nice work!");
   savedSallySayFunction = Sally.sayFunction;
   _root.takeClick._visible = true;
   Sally.sayFunction = function()
   {
      _root.takeClick._visible = false;
      Sally.sayFunction = savedSallySayFunction;
   };
   savedPopupFrontClose();
   checkWins();
}
function losePinGame()
{
   _root.pointer._visible = true;
   _root.manualSay(Sally,"Sorry. Want to\ntry again?");
   savedSallySayFunction = Sally.sayFunction;
   _root.takeClick._visible = true;
   Sally.sayFunction = function()
   {
      _root.takeClick._visible = false;
      Sally.sayFunction = savedSallySayFunction;
   };
   savedPopupFrontClose();
}
function winPianoGame()
{
   _root.popupClip.cleanup();
   char.avatar.completeEvent("peanuts_wonPartyGame4");
   _root.manualSay(char,"I think Snoopy\nreally liked that!");
   savedPopupFrontClose();
   checkWins();
}
function losePianoGame()
{
   _root.popupClip.cleanup();
   _root.manualSay(char,"I don\'t think Snoopy\nliked that. I guess I could\nuse some practice.");
   savedPopupFrontClose();
}
function closePianoGame()
{
   _root.popupClip.cleanup();
   savedPopupFrontClose();
}
function checkWins()
{
   winning = true;
   i = 1;
   while(i <= 4)
   {
      eventName = "peanuts_wonPartyGame" + i;
      if(!char.avatar.checkEvent(eventName))
      {
         winning = false;
      }
      i++;
   }
   if(winning)
   {
      char.avatar.completeEvent("peanuts_wonPartyGames");
      _root.takeClick._visible = true;
      wait = 0;
      onEnterFrame = function()
      {
         wait++;
         if(wait > 60)
         {
            delete onEnterFrame;
            panChar = Lucy;
            changePeanutsEyes(Lucy,"EyesNormal");
            changePeanutsMouth(Lucy,"MouthHappy");
            Lucy._xscale = 100;
            _root.manualSay(Lucy,"This party\'s been fun, but it\'s\ntime for tricks or treats!\nLet\'s put on our costumes!");
            Lucy.sayFunction = function()
            {
               delete this.sayFunction;
               fadeOverlay._x = - _parent._x;
               fadeOverlay._y = - _parent._y;
               fadeOverlay._alpha = 0;
               fadeOverlay.swapDepths(getNextHighestDepth());
               fadeOverlay._visible = true;
               fadeOverlay.onEnterFrame = function()
               {
                  this._alpha += 2;
                  if(this._alpha > 200)
                  {
                     delete this.onEnterFrame;
                     char.loadScene("PeanutsPumpkins",1430,610);
                  }
               };
            };
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadPeanutsChars([Snoopy,CharlieBrown,Lucy,Sally,Violet,Schroeder,PigPen]);
}
function initPeanutsChars()
{
   Snoopy.createNPC(100,100,0,0);
   Snoopy.avatar.nextFrame();
   changePeanutsAvatar(Snoopy,"AvatarAce");
   CharlieBrown.createNPC(50,50,0,0);
   CharlieBrown.avatar.nextFrame();
   Lucy.createNPC(0,0,0,0);
   Lucy.avatar.nextFrame();
   changePeanutsMouth(Lucy,"MouthHappy");
   Sally.createNPC(0,0,0,0);
   Sally.avatar.nextFrame();
   changePeanutsMouth(Sally,"MouthHappy");
   Violet.createNPC(0,0,0,0);
   Violet.avatar.nextFrame();
   PigPen.createNPC(200,200,0,0);
   PigPen.avatar.nextFrame();
   PigPen.interaction = "phrase";
   PigPen.talkyText = "I can\'t wait for tricks or treats!\nBut first let\'s see if you can\nwin at all the party games.";
   Schroeder.createNPC(0,0,0,0);
   Schroeder.avatar.nextFrame();
   Schroeder._xscale *= -1;
   _root.nextFrame();
}
baseGround = 488;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Violets House";
roomNo = 355;
hasItems = false;
bagNum = 220;
suckerNum = 221;
invitationNum = 222;
blanketNum = 223;
footballNum = 224;
penNum = 225;
maskNum = 226;
candyNum = 227;
medallionNum = 1015;
changeCloseButton();
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(0);
