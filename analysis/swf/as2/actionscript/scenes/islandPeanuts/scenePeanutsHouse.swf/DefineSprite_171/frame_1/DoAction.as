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
   setComics();
   pen._visible = false;
   if(char.avatar.checkEvent("peanuts_turnedNight"))
   {
      bgVector.nextFrame();
      _root.makeBackground();
   }
   if(char.avatar.checkItem(medallionNum))
   {
      setEnd();
   }
   else if(char.avatar.checkItem(invitationNum))
   {
      hideAllNPCs();
      setPen();
   }
   else if(char.avatar.checkItem(bagNum) || char.avatar.checkEvent("peanuts_usedBag"))
   {
      setWritingLetter();
   }
   else if(char.avatar.checkEvent("peanuts_movedPumpkin"))
   {
      setPumpkinCarve();
   }
   else
   {
      Linus._visible = false;
      CharlieBrown._visible = false;
      setLucyStart();
   }
}
function setComics()
{
   comics.onRollOver = _root.useArrow;
   comics.onRelease = function()
   {
      _root.popup("Peanuts/Comics.swf",true);
   };
}
function setEnd()
{
   CharlieBrown._visible = false;
   changePeanutsAvatar(Linus,"AvatarSleepy");
   Linus.interaction = "statement";
   char.talkyText = "Poor Linus. I guess there\'s\nalways next year.";
   Linus._x = Linus.targetX = 315;
   Linus.Static = false;
   Linus.maxLeft = Linus._x - 100;
   Linus.maxRight = Linus._x + 100;
   Lucy.interaction = "phrase";
   Lucy.talkyText = "Thanks for taking\ncare of my brother.";
   Lucy.Static = false;
   Lucy.maxLeft = Lucy._x - 400;
   Lucy.maxRight = Lucy._x + 100;
}
function setLucyStart()
{
   Lucy.Static = false;
   Lucy.maxLeft = Lucy._x - 200;
   Lucy.maxRight = Lucy._x + 400;
   Lucy.interaction = "phrase";
   Lucy.talkyText = "I\'d better head over to the\npumpkin patch to make sure\nthat blockhead brother of mine\ngets the biggest pumpkin.";
   Lucy.targetFunction = function()
   {
      changePeanutsEyes(Lucy,"EyesAngry");
   };
}
function setPen()
{
   if(!char.avatar.checkItem(penNum) && !char.avatar.checkEvent("peanuts_usedPen"))
   {
      pen._visible = true;
      pen.id = "hit";
      pen.item = penNum;
      pen.funcName = "itemHit";
   }
}
function hideAllNPCs()
{
   Linus._visible = false;
   Lucy._visible = false;
   CharlieBrown._visible = false;
}
function setPumpkinCarve()
{
   CharlieBrown._visible = false;
   LucyCarving._visible = true;
   Lucy._xscale *= -1;
   Lucy.interaction = "phrase";
   Lucy.talkyText = "I\'m surprised you\nmanaged to get it here\nin one piece.";
   Linus.interaction = "phrase";
   Linus.talkyText = "Thanks for your help! Here\'s\nthat bag I promised.";
   Linus.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   Linus.sayFunction = function()
   {
      delete this.sayFunction;
      delete this.targetFunction;
      _root.pickedItem = bagNum;
      char.avatar.getItem(bagNum);
      _root.popup("getcard.swf");
      getFunction = function()
      {
         delete getFunction;
         carvePumpkin();
      };
   };
}
function carvePumpkin()
{
   char._xscale = char.charScale;
   LucyCarving.play();
}
function finishPumpkin()
{
   changePeanutsEyes(Linus,"EyesNormal");
   _root.manualSay(Linus,"Oh, you didn\'t tell\nme you were going\nto kill it!");
   Linus.sayFunction = function()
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
            setWritingLetter();
            this.onEnterFrame = function()
            {
               this._alpha -= 2;
               if(this._alpha < 0)
               {
                  delete this.onEnterFrame;
                  this._visible = false;
                  startGPTalk();
               }
            };
         }
      };
   };
}
function startGPTalk()
{
   CharlieBrown._visible = true;
   CharlieBrown.clickTarget(Linus._x + 250,Linus._y);
   Linus.onPress();
   changePeanutsMouth(Linus,"MouthHappy");
   Linus.talkyText = "On Halloween night,\nthe Great Pumpkin rises out\nof his pumpkin patch...";
   Linus.sayFunction = function()
   {
      _root.manualSay(Linus,"...and flies through the air\nwith his bag of toys for\nall the children.");
      Linus.sayFunction = function()
      {
         changePeanutsMouth(Linus,"MouthNormal");
         _root.manualSay(CharlieBrown,"You must be crazy. When are\nyou going to stop believing in\nsomething that isn\'t true?");
         CharlieBrown.sayFunction = function()
         {
            changePeanutsEyes(Linus,"EyesAngry");
            _root.manualSay(Linus,"When you stop believing in\nthat fellow with the red\nsuit and white beard who\ngoes \'\'Ho, ho, ho!\'\'");
            Linus.sayFunction = function()
            {
               changePeanutsEyes(Linus,"EyesNormal");
               changePeanutsEyes(CharlieBrown,"EyesSad");
               _root.manualSay(CharlieBrown,"We are obviously separated by\ndenominational differences.");
               CharlieBrown.sayFunction = function()
               {
                  CharlieBrown.clickTarget(doorExit._x,doorExit._y);
                  wait = 0;
                  onEnterFrame = function()
                  {
                     wait++;
                     if(wait > 50)
                     {
                        delete onEnterFrame;
                        CharlieBrown._visible = false;
                        _root.takeClick._visible = false;
                        Linus.talkyText = "I have to finish\nwriting my letter\nto the Great Pumpkin.";
                        delete Linus.sayFunction;
                     }
                  };
               };
            };
         };
      };
   };
}
function setWritingLetter()
{
   CharlieBrown._visible = false;
   Lucy._visible = false;
   LucyCarving._visible = false;
   changePeanutsMouth(Linus,"MouthNormal");
   Linus._x = Linus.targetX = 670;
   Linus._xscale = -100;
   Linus.interaction = "phrase";
   Linus.talkyText = "I have to finish\nwriting my letter\nto the Great Pumpkin.";
   delete Linus.targetFunction;
   delete Linus.sayFunction;
}
function useSucker()
{
   if(Math.abs(char._x - Linus._x) < 350)
   {
      _root.takeClick._visible = true;
      changePeanutsMouth(Linus,"MouthHappy");
      Linus.talkyText = "Wow! Is that a\nlemon-flavored sucker?";
      Linus.onPress();
      Linus.sayFunction = function()
      {
         _root.pickedItem = suckerNum;
         _root.giveTarget = Linus;
         _root.popup("givecard.swf");
         Linus.giveFunction = function()
         {
            _root.manualSay(Linus,"Thanks! You can have my\ninvitation to the party. I\'ve\ngot a prior engagement at\nthe pumpkin patch.");
            Linus.sayFunction = function()
            {
               delete this.sayFunction;
               _root.pickedItem = invitationNum;
               _root.popup("getcard.swf");
               char.avatar.deleteItem(suckerNum);
               char.avatar.getItem(invitationNum);
               getFunction = function()
               {
                  delete getFunction;
                  setPen();
                  Linus.clickTarget(doorExit._x,doorExit._y);
                  wait = 0;
                  onEnterFrame = function()
                  {
                     wait++;
                     if(wait > 90)
                     {
                        delete onEnterFrame;
                        Linus._visible = false;
                        _root.takeClick._visible = false;
                     }
                  };
               };
            };
         };
      };
   }
   else
   {
      _root.manualSay(char,"I think someone else might\nlike this sucker.");
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadPeanutsChars([Linus,CharlieBrown,Lucy]);
}
function initPeanutsChars()
{
   Linus.createNPC(0,0,0,0);
   Linus.avatar.nextFrame();
   changePeanutsAvatar(Linus,"AvatarBlanket");
   Lucy.createNPC(0,0,0,0);
   Lucy.avatar.nextFrame();
   CharlieBrown.createNPC(0,0,0,0);
   CharlieBrown.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 480;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Van Pelt House";
roomNo = 354;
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
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
