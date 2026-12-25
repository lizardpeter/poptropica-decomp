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
function adPrep()
{
   wallHit.id = null;
}
function init()
{
   _root.checkNPCFriend(char1);
   if(char.avatar.checkEvent("peanuts_turnedNight"))
   {
      makeNight();
      flag.art.nextFrame();
      debris._visible = false;
   }
   else
   {
      fireflies._visible = false;
   }
   if(!char.avatar.checkItem(invitationNum) && !char.avatar.checkItem(bagNum) && !char.avatar.checkEvent("peanuts_usedBag"))
   {
      setCharlieHappy();
   }
   else
   {
      CharlieBrown._visible = false;
   }
   if(!char.avatar.checkEvent("peanuts_usedBag"))
   {
      setPigPen();
   }
   else
   {
      PigPen._visible = false;
   }
   if(char.avatar.checkEvent("peanuts_wonLeaves") && !char.avatar.checkEvent("peanuts_usedBlanket"))
   {
      setLinus();
   }
   else
   {
      Linus._visible = false;
   }
}
function init2()
{
}
function setCharlieHappy()
{
   CharlieBrown.interaction = "chat";
   CharlieBrown.q1 = "Why do you\nlook so happy?";
   CharlieBrown.a1 = "I got an invitation\nto a Halloween party!";
   CharlieBrown.q2 = "That doesn\'t seem\nso exciting.";
   CharlieBrown.a2 = "It\'s the first time\nI\'ve ever been invited\nto a party.";
   CharlieBrown.q3 = "Is everybody going\nto the party?";
   CharlieBrown.a3 = "Everybody except Linus.\nHe\'s in the pumpkin patch.";
   changePeanutsMouth(CharlieBrown,"MouthHappy");
   CharlieBrown.targetFunction = function()
   {
      CharlieBrown.avatar.gotoAndPlay("stand");
      changePeanutsMouth(CharlieBrown,"MouthHappy");
      changePeanutsEyes(CharlieBrown,"EyesNormal");
      if(CharlieBrown.Static)
      {
         CharlieBrown.Static = false;
         CharlieBrown.maxLeft = CharlieBrown._x - 700;
         CharlieBrown.maxRight = CharlieBrown._x + 300;
      }
   };
   CharlieBrown.askFunction2 = function()
   {
      changePeanutsEyes(CharlieBrown,"EyesSad");
      changePeanutsMouth(CharlieBrown,"MouthNormal");
      CharlieBrown.avatar.head.mouth.gotoAndStop("talk");
   };
   CharlieBrown.askFunction3 = function()
   {
      changePeanutsMouth(CharlieBrown,"MouthNormal");
      CharlieBrown.avatar.head.mouth.gotoAndStop("talk");
   };
   CharlieBrown.avatar.gotoAndPlay("happyDance");
}
function setPigPen()
{
   PigPen.interaction = "phrase";
   PigPen.talkyText = "I can\'t go trick-or-treating\ntonight unless I have something\nto put my candy in!";
}
function useBag()
{
   if(Math.abs(char._x - PigPen._x) < 350)
   {
      _root.takeClick._visible = true;
      PigPen.talkyText = "That bag is perfect\nfor trick-or-treating!";
      PigPen.onPress();
      PigPen.sayFunction = function()
      {
         _root.pickedItem = bagNum;
         _root.giveTarget = PigPen;
         _root.popup("givecard.swf");
         PigPen.giveFunction = function()
         {
            _root.manualSay(PigPen,"Thanks! Here, take\nthis sucker. It\'s\nlemon-flavored. Blech!");
            PigPen.sayFunction = function()
            {
               delete this.sayFunction;
               PigPen.talkyText = "Thanks again!";
               _root.pickedItem = suckerNum;
               _root.popup("getcard.swf");
               _root.takeClick._visible = false;
               char.avatar.deleteItem(bagNum);
               char.avatar.getItem(suckerNum);
               char.avatar.completeEvent("peanuts_usedBag");
               checkNonMemberBlock(true);
            };
         };
      };
   }
   else
   {
      _root.manualSay(char,"This is not a good\nplace to use the bag.");
   }
}
function setLinus()
{
   Linus._xscale = -100;
   Linus.interaction = "phrase";
   Linus.talkyText = "Where did I put my blanket?";
}
function useBlanket()
{
   if(Math.abs(char._x - Linus._x) < 350)
   {
      _root.takeClick._visible = true;
      Linus.talkyText = "You found my blanket!\nThank you!";
      Linus.onPress();
      Linus.sayFunction = function()
      {
         _root.pickedItem = blanketNum;
         _root.giveTarget = Linus;
         _root.popup("givecard.swf");
         Linus.giveFunction = function()
         {
            changePeanutsAvatar(Linus,"AvatarBlanket");
            Linus._visible = false;
            LinusMailing._visible = true;
            LinusMailing.play();
            char.avatar.deleteItem(blanketNum);
            char.avatar.completeEvent("peanuts_usedBlanket");
         };
      };
   }
   else
   {
      _root.manualSay(char,"I don\'t need to use\nthe blanket right here.");
   }
}
function finishMailingAnimation()
{
   LinusMailing._visible = false;
   Linus._visible = true;
   _root.manualSay(Linus,"I\'m off to wait for\nthe Great Pumpkin! Do\nyou want to come?");
   Linus.sayFunction = function()
   {
      _root.manualSay(char,"I\'d rather go\nto the party.");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(Linus,"I\'ll tell the Great Pumpkin\nyou had a good excuse.\nHe\'s a strong supporter\nof Halloween merriment.");
         Linus.sayFunction = function()
         {
            Linus.clickTarget(Linus._x + 700,Linus._y);
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 100)
               {
                  delete onEnterFrame;
                  Linus._visible = false;
                  _root.takeClick._visible = false;
               }
            };
         };
      };
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   loadPeanutsChars([CharlieBrown,PigPen,Linus]);
}
function initPeanutsChars()
{
   CharlieBrown.createNPC(0,0,0,0);
   CharlieBrown.avatar.nextFrame();
   PigPen.createNPC(600,600,0,0);
   PigPen.avatar.nextFrame();
   Linus.createNPC(0,0,0,0);
   Linus.avatar.nextFrame();
   checkNonMemberBlock(false);
   _root.nextFrame();
}
function checkNonMemberBlock(doPopup)
{
   if(!_root.isActiveMember())
   {
      if(doPopup)
      {
         _root.takeClick._visible = false;
         _root.popup("Peanuts/nonMemberBlock.swf",true);
      }
      if(char.avatar.checkItem(suckerNum))
      {
         block1._x = -37;
         block1._y = 588.95;
         block1.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Peanuts/nonMemberBlock.swf",true);
         };
         block2._x = 860.4;
         block2._y = 545.95;
         block2.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Peanuts/nonMemberBlock.swf",true);
         };
         block3._x = 1834.4;
         block3._y = 485.95;
         block3.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Peanuts/nonMemberBlock.swf",true);
         };
         block4._x = 3531.7;
         block4._y = 491.95;
         block4.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Peanuts/nonMemberBlock.swf",true);
         };
         block5._x = 4329.3;
         block5._y = 501.85;
         block5.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Peanuts/nonMemberBlock.swf",true);
         };
         block6._x = 5784.15;
         block6._y = 582.1;
         block6.onPress = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Peanuts/nonMemberBlock.swf",true);
         };
      }
   }
}
baseGround = 770;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 351;
hasItems = false;
LinusMailing._visible = false;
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
_root.loadSceneChars(1);
