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
   costumes._visible = false;
   if(char.avatar.checkEvent("peanuts_turnedNight"))
   {
      makeNight();
      debris._visible = false;
   }
   else
   {
      GP._visible = false;
      fireflies._visible = false;
   }
   if(char.avatar.checkItem(medallionNum))
   {
      hideNPCs();
   }
   else if(char.avatar.checkItem(candyNum))
   {
      setLinusWithSally();
   }
   else if(char.avatar.checkEvent("peanuts_startedTricks"))
   {
      setLinusWithSally();
      initTrickOrTreat();
   }
   else if(char.avatar.checkEvent("peanuts_wonPartyGames"))
   {
      setLinusWithSally();
      trickOrTreating = true;
   }
   else if(char.avatar.checkEvent("peanuts_usedBlanket"))
   {
      setLinusAlone();
   }
   else if(char.avatar.checkEvent("peanuts_movedPumpkin"))
   {
      hideNPCs();
   }
   else if(char.avatar.checkEvent("peanuts_foundPumpkin"))
   {
      setGotPumpkin();
   }
   else
   {
      setGetPumpkin();
   }
}
function init2()
{
   if(trickOrTreating)
   {
      _root.takeClick._visible = true;
      char._x = 1430;
      costumes._visible = true;
      i = 1;
      while(i <= 4)
      {
         npc = costumes["npc" + i];
         npc.startScale = npc._yscale;
         npc.t = Math.random() * 6;
         npc.onEnterFrame = breathe;
         i++;
      }
      Sally._visible = false;
      char._xscale = char.charScale;
      _root.manualSay(Lucy,"All right, once and\nfor all, are you coming\nor are you staying?");
      Lucy.sayFunction = function()
      {
         changePeanutsMouth(Linus,"MouthHappy");
         Sally._x = 1100;
         Sally._visible = true;
         Sally.clickClipTarget(SallyTarget);
      };
      Sally.reachedTargetFunction = function()
      {
         startHearts();
         changePeanutsEyes(Sally,"EyesHappy");
         changePeanutsMouth(Sally,"MouthHappy");
         _root.manualSay(Linus,"I\'m glad you\ncame back, Sally.");
         Linus.sayFunction = function()
         {
            delete onEnterFrame;
            changePeanutsEyes(Sally,"EyesAngry");
            changePeanutsMouth(Sally,"MouthSad");
            _root.manualSay(Sally,Sally.talkyText);
            Sally.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(Linus,Linus.talkyText);
               Linus.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.manualSay(Lucy,"Oh good grief!\nCome on gang, it\'s time\nfor tricks or treats.");
                  Lucy.sayFunction = function()
                  {
                     costumesLeave();
                  };
               };
            };
         };
      };
   }
}
function breathe()
{
   this.t += 0.1;
   this._yscale = this.startScale + 0.5 * Math.sin(this.t);
}
function costumesLeave()
{
   costumes.onEnterFrame = function()
   {
      this._x -= 4;
      if(this._x < 900)
      {
         delete this.onEnterFrame;
         this._visible = false;
         initTrickOrTreat();
      }
   };
   i = 1;
   while(i <= 4)
   {
      npc = costumes["npc" + i];
      npc._xscale *= -1;
      npc.startY = npc._y;
      npc.t = Math.random() * 6;
      npc.onEnterFrame = walk;
      i++;
   }
}
function walk()
{
   this.t += 0.4;
   this._y = this.startY - Math.abs(5 * Math.sin(this.t));
}
function initTrickOrTreat()
{
   _root.takeClick._visible = false;
   exitHit.desc = ["TrickOrTreat",300,400];
   exitHit.labelText = "TRICKS OR TREATS";
   char.avatar.completeEvent("peanuts_startedTricks");
}
function useCandy()
{
   _root.hideSay(Sally);
   _root.takeClick._visible = true;
   Sally.talkyText = "You brought me some candy!?";
   Sally.onPress();
   Sally.targetFunction = function()
   {
      changePeanutsEyes(Sally,"EyesNormal");
      changePeanutsMouth(Sally,"MouthHappy");
   };
   Sally.sayFunction = function()
   {
      _root.pickedItem = candyNum;
      _root.giveTarget = Sally;
      _root.popup("givecard.swf");
      Sally.giveFunction = function()
      {
         char.avatar.deleteItem(candyNum);
         char._xscale = - char.charScale;
         _root.manualSay(Linus,"Thank you! The only thing\nthat will make this night\nbetter is the inevitable\narrival of the Great Pumpkin.");
         Linus.sayFunction = function()
         {
            char._xscale = char.charScale;
            _root.manualSay(char,"Hey! Did you\nhear something?\nWhat is that!?");
            shakeGreatPumpkin();
            char.sayFunction = function()
            {
               delete this.sayFunction;
               Sally._xscale = 100;
               changePeanutsEyes(Sally,"EyesNormal");
               changePeanutsMouth(Sally,"MouthNormal");
               changePeanutsEyes(Linus,"EyesSurprised");
               _root.manualSay(Linus,"What\'s that? What\'s that?\nI hear the Great Pumpkin!");
               Linus.sayFunction = function()
               {
                  moveGreatPumpkin();
               };
            };
         };
      };
   };
}
function shakeGreatPumpkin()
{
   GP.mag = 6;
   GP.bx = GP._x;
   GP.t = 0;
   GP.onEnterFrame = function()
   {
      this.t += 1;
      this._x = this.bx + this.mag * Math.sin(this.t);
      if(this.mag > 0)
      {
         this.mag -= 0.5;
      }
      if(Math.random() * 20 < 1)
      {
         this.mag = 6;
      }
   };
}
function moveGreatPumpkin()
{
   GP.onEnterFrame = function()
   {
      this._y -= 1.5;
      if(this._y < 500)
      {
         changePeanutsEyes(Linus,"EyesNormal");
         this.onEnterFrame = function()
         {
            this.snoopyShadow._alpha -= 2;
            if(this.snoopyShadow._alpha < -50)
            {
               this.vy = 0;
               this.onEnterFrame = function()
               {
                  this.vy += 1.5;
                  this._y += this.vy;
                  if(this._y > 850)
                  {
                     delete this.onEnterFrame;
                     this._visible = false;
                     endGreatPumpkin();
                  }
               };
            }
         };
      }
   };
}
function endGreatPumpkin()
{
   changePeanutsEyes(Sally,"EyesAngry");
   changePeanutsMouth(Sally,"MouthSad");
   Sally._xscale = -100;
   _root.manualSay(Sally,"I was robbed! I spent the whole\nnight waiting for the Great\nPumpkin, when I could have been\nout for tricks or treats!");
   Sally.sayFunction = function()
   {
      _root.manualSay(Sally,"Halloween is over, and I\nmissed it! You blockhead!");
      Sally.sayFunction = function()
      {
         _root.manualSay(Linus,"You\'ve heard about the\nfury of a woman scorned?");
         Linus.sayFunction = function()
         {
            _root.manualSay(Linus,"That\'s nothing compared to the\nfury of a woman who has been\ncheated out of tricks or treats.");
            Linus.sayFunction = function()
            {
               Sally.clickClipTarget(SallyTarget2);
               Sally.reachedTargetFunction = function()
               {
                  Sally._visible = false;
                  _root.manualSay(Linus,"Sally! If the Great Pumpkin comes,\nI\'ll put in a good word for you.");
                  Linus.sayFunction = function()
                  {
                     char._xscale = - char.charScale;
                     changePeanutsEyes(Linus,"EyesSurprised");
                     _root.manualSay(Linus,"Good grief - I said \'\'if!\'\'\nI meant when he comes!");
                     Linus.sayFunction = function()
                     {
                        _root.manualSay(Linus,"I\'m doomed.");
                        Linus.sayFunction = function()
                        {
                           changePeanutsEyes(Linus,"EyesNormal");
                           _root.manualSay(char,"Don\'t worry. I\'ll\nwait with you.");
                           char.sayFunction = function()
                           {
                              delete this.sayFunction;
                              startNightfall();
                           };
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function startNightfall()
{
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
         setLinusSleepy();
         this.onEnterFrame = function()
         {
            this._alpha -= 2;
            if(this._alpha < 0)
            {
               delete this.onEnterFrame;
               this._visible = false;
               startEndSequence();
            }
         };
      }
   };
}
function setLinusSleepy()
{
   Linus._x = Linus.targetX = 1622;
   changePeanutsAvatar(Linus,"AvatarShiver");
   Lucy._visible = true;
   Lucy._x = -300;
   _parent._x = 0;
   fadeOverlay._x = 0;
   panChar = Lucy;
   char._x = SallyTarget._x - 150;
   char._xscale = - char.charScale;
   Lucy.clickClipTarget(SallyTarget);
   Lucy.reachedTargetFunction = function()
   {
      changePeanutsEyes(Lucy,"EyesAngry");
      _root.manualSay(Lucy,"Linus! Wake up!");
      Lucy.sayFunction = function()
      {
         changePeanutsAvatar(Linus,"AvatarSleepy");
         changePeanutsEyes(Lucy,"EyesNormal");
         panChar = char;
         Lucy._xscale = 100;
         _root.manualSay(Lucy,"Thanks for taking\ncare of my brother.");
         Lucy.sayFunction = function()
         {
            _root.manualSay(Lucy,"Here\'s a reward for\nall your trouble.");
            Lucy.sayFunction = function()
            {
               _root.pickedItem = medallionNum;
               char.avatar.getItem(medallionNum);
               _root.popup("congrats.swf");
               onEnterFrame = function()
               {
                  if(!pausedGame)
                  {
                     char.airControl = false;
                     Lucy.clickTarget(-100,Lucy._y);
                     Linus.clickTarget(-100,Linus._y);
                     wait = 0;
                     onEnterFrame = function()
                     {
                        wait++;
                        if(wait > 90)
                        {
                           delete onEnterFrame;
                           _root.takeClick._visible = false;
                           Lucy._visible = Linus._visible = false;
                        }
                     };
                  }
               };
            };
         };
      };
   };
}
function startHearts()
{
   onEnterFrame = function()
   {
      if(Math.random() < 0.1)
      {
         heart = attachMovie("Heart","heart" + getNextHighestDepth(),getNextHighestDepth());
         heart._x = Sally._x + Math.random() * 40 - 20;
         heart._y = Sally._y - 100;
         heart._xscale = heart._yscale = 0;
         heart.onEnterFrame = function()
         {
            this._xscale = this._yscale += (100 - this._xscale) / 8;
            this._y -= 2;
            if(this._y < Sally._y - 180)
            {
               delete this.onEnterFrame;
               this.removeMovieClip();
            }
         };
      }
   };
}
function setLinusWithSally()
{
   Lucy._visible = false;
   Linus.Static = true;
   Linus._x = Linus.targetX = 1615;
   Linus._xscale = 100;
   changePeanutsAvatar(Linus,"AvatarBlanket");
   changePeanutsMouth(Linus,"MouthNormal");
   Linus.interaction = "phrase";
   Linus.talkyText = "The Great Pumpkin\'s got\nto pick this pumpkin\npatch. He\'s got to!";
   Linus.sayFunction = function()
   {
      _root.manualSay(Sally,"Just think of all the\ncandy we\'re missing!");
   };
   changePeanutsEyes(Sally,"EyesAngry");
   changePeanutsMouth(Sally,"MouthSad");
   Sally.interaction = "phrase";
   Sally.talkyText = "If you try to hold my\nhand, I\'ll slug you!";
   Sally.heartPotion();
}
function setLinusAlone()
{
   Lucy._visible = Sally._visible = false;
   changePeanutsAvatar(Linus,"AvatarBlanket");
   changePeanutsMouth(Linus,"MouthHappy");
   Linus.interaction = "phrase";
   Linus.talkyText = "The Great Pumpkin\nwill be here tonight.\nI\'m sure of it!";
}
function hideNPCs()
{
   Linus._visible = Lucy._visible = Sally._visible = false;
}
function setGetPumpkin()
{
   Sally._visible = false;
   Linus.interaction = "phrase";
   Linus.talkyText = "Lucy wants me to find the\nbiggest, heaviest pumpkin in\nthe patch. Can you help?";
   changePeanutsAvatar(Linus,"AvatarBlanket");
   Linus.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   Linus.sayFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Peanuts/BiggestPumpkin.swf",true,true);
   };
   Lucy.interaction = "phrase";
   Lucy.talkyText = "This is going to take all\nday! Linus is hopeless.\nI only expect perfection.";
   Lucy.targetFunction = function()
   {
      changePeanutsEyes(Lucy,"EyesAngry");
   };
   Lucy.sayFunction = function()
   {
      changePeanutsEyes(Lucy,"EyesNormal");
   };
}
function winPumpkinGame()
{
   _root.popupClose.btnClose.onRelease();
   char.avatar.completeEvent("peanuts_foundPumpkin");
   _root.takeClick._visible = true;
   Lucy.onPress();
   setGotPumpkin();
}
function setGotPumpkin()
{
   Sally._visible = false;
   Lucy.interaction = "phrase";
   Linus.interaction = "phrase";
   Lucy.talkyText = "Well, you picked a good pumpkin,\nbut I doubt you blockheads can get\nit back to our house in one piece!";
   Linus.talkyText = "I\'m doomed! Can you get\nthis pumpkin back to my house\nfor me? If you do I\'ll give\nyou my trick-or-treat bag.";
   changePeanutsAvatar(Linus,"AvatarBlanket");
   Lucy.sayFunction = function()
   {
      Linus.onPress();
   };
   delete Linus.targetFunction;
   Linus.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      Linus.onPress();
      Linus.interaction = "chat";
      Linus.q1 = "";
      Linus.q2 = "Sure.";
      Linus.a2 = "Thank you! Just be careful\nwith that pumpkin.";
      Linus.q3 = "No thanks.";
      Linus.a3 = "I\'m doomed!";
      Linus.askFunction2 = function()
      {
         _root.takeClick._visible = true;
      };
      Linus.chatFunction2 = function()
      {
         char.loadScene("PumpkinPush",7840,310);
      };
      Lucy.talkyText = "So are you going\nto help Linus or not?";
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadPeanutsChars([Linus,Lucy,Sally]);
}
function initPeanutsChars()
{
   Linus.createNPC(200,100,0,0);
   Linus.avatar.nextFrame();
   Lucy.createNPC(0,0,0,0);
   Lucy.avatar.nextFrame();
   Lucy._xscale *= -1;
   Sally.createNPC(0,0,0,0);
   Sally.avatar.nextFrame();
   Sally._xscale *= -1;
   _root.nextFrame();
}
baseGround = 610;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Pumpkin Patch";
roomNo = 352;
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
_root.makeForeground();
_root.loadSceneChars(0);
