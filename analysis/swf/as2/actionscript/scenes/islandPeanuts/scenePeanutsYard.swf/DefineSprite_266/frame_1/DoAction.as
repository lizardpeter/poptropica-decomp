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
   footballAnimation._visible = false;
   LinusJump._visible = false;
   leaves._visible = false;
   football._visible = false;
   footballItem._visible = false;
   setHat();
   if(char.avatar.checkItem(medallionNum))
   {
      setEnd();
      delete debris.onEnterFrame;
      debris._visible = false;
      makeNight();
      hat._visible = false;
      Lucy._visible = false;
      Linus._visible = false;
   }
   else if(char.avatar.checkEvent("peanuts_turnedNight"))
   {
      delete debris.onEnterFrame;
      debris._visible = false;
      makeNight();
      hat._visible = false;
      CharlieBrown._visible = false;
      Lucy._visible = false;
      Linus._visible = false;
      Snoopy._visible = false;
   }
   else if(char.avatar.checkEvent("peanuts_usedFootball"))
   {
      setSnoopyHat();
   }
   else if(char.avatar.checkItem(footballNum))
   {
      setSnoopy();
      CharlieBrown._visible = false;
      Linus._visible = false;
      Lucy._visible = false;
   }
   else if(char.avatar.checkEvent("peanuts_usedPen"))
   {
      showFootballItem();
      setSnoopy();
      CharlieBrown._visible = false;
      Linus._visible = false;
      Lucy._visible = false;
   }
   else if(char.avatar.checkEvent("peanuts_usedBlanket"))
   {
      setFootballAnimation();
      setSnoopy();
   }
   else if(char.avatar.checkItem(blanketNum))
   {
      CharlieBrown._visible = false;
      Linus._visible = false;
      Lucy._visible = false;
      setSnoopyStart();
   }
   else if(char.avatar.checkEvent("peanuts_wonLeaves"))
   {
      setBlanketSearch();
      setSnoopyStart();
   }
   else if(char.avatar.checkItem(invitationNum))
   {
      setLeavesGame();
      setSnoopyStart();
   }
   else
   {
      CharlieBrown._visible = false;
      Lucy._visible = false;
      Linus._visible = false;
      setSnoopyStart();
   }
}
function setEnd()
{
   changePeanutsMouth(CharlieBrown,"MouthSad");
   CharlieBrown.interaction = "phrase";
   CharlieBrown.talkyText = "Sigh... another Halloween has come\nand gone. I went trick-or-treating\nand all I got was a bag of rocks.";
   CharlieBrown.Static = false;
   CharlieBrown.maxLeft = CharlieBrown._x - 600;
   CharlieBrown.maxRight = CharlieBrown._x + 400;
   Snoopy.interaction = "statement";
   char.talkyText = "Looks like Snoopy is\nback to his old self.";
}
function usePen()
{
   if(Lucy._visible && (Math.abs(char._x - CharlieBrown._x) < 350 || Math.abs(char._x - Lucy._x) < 350))
   {
      _root.takeClick._visible = true;
      changePeanutsAvatar(CharlieBrown,"AvatarPaper");
      delete CharlieBrown.targetFunction;
      CharlieBrown.interaction = "phrase";
      CharlieBrown.talkyText = "Great, you found a pen! Now\nwe can sign that document.";
      CharlieBrown.onPress();
      CharlieBrown.sayFunction = function()
      {
         _root.pickedItem = penNum;
         _root.giveTarget = CharlieBrown;
         _root.popup("givecard.swf");
         CharlieBrown.giveFunction = function()
         {
            _root.popup("Peanuts/Signature.swf");
         };
      };
   }
   else
   {
      _root.manualSay(char,"There\'s no point in using\nthe pen right here.");
   }
}
function finishSignatureAnimation()
{
   _root.popupBack.btnClose.onRelease();
   changePeanutsEyes(CharlieBrown,"EyesAngry");
   changePeanutsMouth(CharlieBrown,"MouthHappy");
   _root.manualSay(CharlieBrown,"Now I\'ll finally\nkick that football!");
   CharlieBrown.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = CharlieBrown;
      CharlieBrown.clickClipTarget(startFootballTarget);
      CharlieBrown.reachedTargetFunction = function()
      {
         CharlieBrown._xscale = 100;
         startFootballAnimation();
      };
   };
}
function setFootballAnimation()
{
   Linus._visible = false;
   changePeanutsAvatar(Lucy,"AvatarFootball");
   CharlieBrown.interaction = "none";
   CharlieBrown.talkyText = "Rats! I don\'t have a pen.\nCan you get a pen for me?";
   Lucy._xscale = -100;
   Lucy.interaction = "none";
   Lucy.talkyText = "Can you bring us a pen?";
   Lucy.targetFunction = CharlieBrown.targetFunction = startFootballTalk;
}
function startFootballTalk()
{
   _root.takeClick._visible = true;
   char._xscale = char.charScale;
   _root.manualSay(Lucy,"Hey Charlie Brown, how about\npracticing a few placekicks?");
   Lucy.sayFunction = function()
   {
      changePeanutsEyes(CharlieBrown,"EyesAngry");
      changePeanutsMouth(CharlieBrown,"MouthSad");
      _root.manualSay(CharlieBrown,"You just want me to come\nrunning up to kick that ball so\nyou can pull it away and see\nme land flat on my back.");
      CharlieBrown.sayFunction = function()
      {
         _root.manualSay(Lucy,"This time you can trust me. See,\nhere\'s a document testifying that\nI promise not to pull it away.");
         Lucy.sayFunction = function()
         {
            changePeanutsAvatar(CharlieBrown,"AvatarPaper");
            _root.manualSay(Lucy,"Just give me a pen\nand we\'ll sign it.");
            Lucy.sayFunction = function()
            {
               delete this.sayFunction;
               changePeanutsMouth(CharlieBrown,"MouthNormal");
               changePeanutsEyes(CharlieBrown,"EyesNormal");
               _root.manualSay(CharlieBrown,"I guess if I have a signed\ndocument in my possession,\nI can\'t go wrong.");
               CharlieBrown.sayFunction = function()
               {
                  delete this.sayFunction;
                  _root.takeClick._visible = false;
                  CharlieBrown.interaction = "phrase";
                  Lucy.interaction = "phrase";
                  delete Lucy.targetFunction;
                  delete CharlieBrown.targetFunction;
                  CharlieBrown.onPress();
               };
            };
         };
      };
   };
}
function startFootballAnimation()
{
   CharlieBrown.walkMaxSpeed = 12;
   CharlieBrown.maxSpeed = 12;
   CharlieBrown._x = CharlieBrown.startX;
   CharlieBrown.clickTarget(1320,CharlieBrown._y);
   CharlieBrown._visible = false;
   Lucy._visible = false;
   changePeanutsAvatar(Lucy,"AvatarNormal");
   changePeanutsAvatar(CharlieBrown,"AvatarNormal");
   footballAnimation._visible = true;
   footballAnimation.gotoAndPlay(2);
}
function endFootballAnimation()
{
   char._xscale = char.charScale;
   _root.manualSay(Lucy,"Peculiar thing about\nthis document - it was\nnever notarized!");
   Lucy.sayFunction = function()
   {
      showFootballItem();
      Lucy._visible = true;
      CharlieBrown._visible = true;
      CharlieBrown.walkMaxSpeed = 6;
      CharlieBrown.maxSpeed = 6;
      footballAnimation._visible = false;
      CharlieBrown._xscale = -100;
      CharlieBrown._x = CharlieBrown.targetX = CharlieBrown._x - 30;
      Lucy._xscale = 100;
      changePeanutsMouth(CharlieBrown,"MouthNormal");
      _root.manualSay(CharlieBrown,"Come on, we need to get\nour costumes ready before\nthe Halloween party.");
      CharlieBrown.sayFunction = function()
      {
         panChar = char;
         CharlieBrown.clickTarget(rightLimit,CharlieBrown._y);
         Lucy.clickTarget(rightLimit,Lucy._y);
         wait = 0;
         onEnterFrame = function()
         {
            wait++;
            if(wait > 120)
            {
               delete onEnterFrame;
               _root.takeClick._visible = false;
               Lucy._visible = false;
               CharlieBrown._visible = false;
            }
         };
      };
   };
   char.avatar.deleteItem(penNum);
   char.avatar.completeEvent("peanuts_usedPen");
}
function showFootballItem()
{
   footballItem._visible = true;
   footballItem.id = "hit";
   footballItem.item = footballNum;
   footballItem.funcName = "itemHit";
}
function setLeavesGame()
{
   leaves._visible = true;
   Lucy._visible = false;
   Linus._visible = false;
   CharlieBrown._x = CharlieBrown.targetX = 520;
   CharlieBrown.interaction = "phrase";
   CharlieBrown.talkyText = "Hey, Snoopy, could you\nhelp me put these falling\nleaves into a pile?";
   CharlieBrown.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   CharlieBrown.sayFunction = function()
   {
      _root.popup("Peanuts/LeafLander.swf",true,true);
      _root.takeClick._visible = false;
      _root.popupClose.btnClose.onRelease = function()
      {
         _root.popupClip.cleanup();
         savedClose();
      };
   };
}
function winLeafLander()
{
   char.avatar.completeEvent("peanuts_wonLeaves");
   startCharge();
   savedClose();
}
function startCharge()
{
   _root.takeClick._visible = true;
   _root.manualSay(CharlieBrown,"Thanks, old pal.");
   delete CharlieBrown.targetFunction;
   CharlieBrown.sayFunction = function()
   {
      delete this.sayFunction;
      CharlieBrown._xscale = -100;
      changePeanutsMouth(CharlieBrown,"MouthSad");
      changePeanutsEyes(CharlieBrown,"EyesSad");
      Linus.talkHeight = 200;
      _root.manualSay(Linus,"CHAAAAA\nAAARGE!!!");
      Linus.sayFunction = function()
      {
         panChar = leaves;
         LinusJump._visible = true;
         LinusJump.play();
      };
   };
}
function explodeLeaves()
{
   LinusJump._visible = false;
   Linus._visible = true;
   Linus.talkHeight = 100;
   CharlieBrown.talkyText = "Good grief!";
   _root.manualSay(CharlieBrown,"Good grief!");
   CharlieBrown.sayFunction = function()
   {
      delete this.sayFunction;
      _root.manualSay(Linus,"Never jump into a pile of\nleaves with a wet sucker.");
      Linus.sayFunction = function()
      {
         _root.manualSay(Linus,"Now, to mail my letter\nto the Great Pumpkin.");
         Linus.sayFunction = function()
         {
            panChar = char;
            Linus.clickTarget(rightLimit,Linus._y);
            wait = 0;
            onEnterFrame = function()
            {
               wait++;
               if(wait > 50)
               {
                  delete onEnterFrame;
                  _root.takeClick._visible = false;
                  Linus._visible = false;
               }
            };
         };
      };
   };
   leaves.nextFrame();
   i = 1;
   while(i <= 20)
   {
      leaf = attachMovie("Leaf","leaf" + getNextHighestDepth(),getNextHighestDepth());
      leaf._x = leaves._x + Math.random() * 80 - 40;
      leaf._y = leaves._y - Math.random() * 80 - 100;
      leaf._rotation = Math.random() * 360;
      leaf.gotoAndStop(Math.ceil(Math.random() * 2));
      leaf.vx = Math.random() * 40 - 20;
      leaf.vy = Math.random() * 40 - 40;
      leaf.onEnterFrame = moveLeaf;
      i++;
   }
}
function moveLeaf()
{
   this.vy += 1.5;
   this.vx *= 0.95;
   this.vy *= 0.95;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > downLimit)
   {
      this.removeMovieClip();
   }
}
function setBlanketSearch()
{
   Lucy._visible = false;
   Linus._visible = false;
   CharlieBrown._visible = false;
   leaves._visible = true;
   leaves.nextFrame();
   leaves.onRollOver = _root.useArrow;
   leaves.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   leaves.targetFunction = function()
   {
      _root.popup("Peanuts/BlanketSearch.swf",true,true);
   };
}
function getBlanket()
{
   _root.popupClose.btnClose.onRelease();
   leaves._visible = false;
   _root.pickedItem = blanketNum;
   _root.popup("getcard.swf");
   char.avatar.getItem(blanketNum);
}
function setHat()
{
   hat.onRollOver = _root.useArrow;
   hat.onRelease = function()
   {
      _root.manualSay(char,"It\'s out of reach.");
   };
}
function setSnoopy()
{
   changePeanutsAvatar(Snoopy,"AvatarStand");
   Snoopy._x = Snoopy.targetX = 340;
   Snoopy._y = Snoopy.targetY = Snoopy.ground = 444;
   Snoopy._xscale = 100;
   Snoopy.Static = true;
   Snoopy.onPress = function()
   {
      _root.manualSay(char,"It looks like Snoopy is\nwaiting for something.");
   };
}
function setSnoopyStart()
{
   Snoopy.interaction = "statement";
   char.talkyText = "I don\'t think Snoopy\nhas much to say.";
}
function useFootball()
{
   if(char._x < football._x + 650)
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(football);
      football.targetFunction = function()
      {
         char._xscale = - char.charScale;
         football._y -= 50;
         char.action("throw");
         football._visible = true;
         football.vx = 6;
         football.vy = -33;
         panChar = football;
         football.onEnterFrame = moveFootball;
      };
   }
   else
   {
      _root.manualSay(char,"There\'s no point in using\nthe football right here.");
   }
}
function moveFootball()
{
   this.vy += 1;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += 7;
   if(!hitHat && this._y < 50)
   {
      hitHat = true;
      hat._visible = true;
      hat.play();
   }
   if(hitHat && this._y > Snoopy._y)
   {
      panChar = Snoopy;
   }
   if(this._y > downLimit)
   {
      delete this.onEnterFrame;
      this._visible = false;
   }
}
function finishHatAnimation()
{
   hat._visible = false;
   changePeanutsAvatar(Snoopy,"AvatarAce");
   Snoopy.clickTarget(Snoopy._x + 70,Snoopy._y);
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         delete onEnterFrame;
         char.clickClipTarget(doghouseHit);
         doghouseHit.targetFunction = doghouseTarget;
      }
   };
   char.avatar.deleteItem(footballNum);
   char.avatar.completeEvent("peanuts_usedFootball");
}
function doghouseTarget()
{
   panChar = char;
   _root.manualSay(char,"Looks like the World War I\nFlying Ace is ready to\ntake on the Red Baron.");
   char.sayFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Peanuts/AirChase.swf",true,false,true);
   };
}
function setSnoopyHat()
{
   hat._visible = false;
   CharlieBrown._visible = false;
   Lucy._visible = false;
   Linus._visible = false;
   changePeanutsAvatar(Snoopy,"AvatarAce");
   Snoopy.targetFunction = function()
   {
      _root.takeClick._visible = true;
      doghouseTarget();
   };
}
function winAirChase()
{
   char.loadScene("Countryside",390,530);
}
function loseAirChase()
{
   for(var _loc2_ in _root.popupClip)
   {
      delete _root.popupClip[_loc2_];
   }
   _root.popupBack.btnClose.onRelease();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadPeanutsChars([Snoopy,CharlieBrown,Lucy,Linus]);
}
function initPeanutsChars()
{
   Snoopy.createNPC(100,100,0,0);
   Snoopy.avatar.nextFrame();
   Snoopy.interaction = "none";
   CharlieBrown.createNPC(0,0,0,0);
   CharlieBrown.avatar.nextFrame();
   Lucy.createNPC(0,0,0,0);
   Lucy.avatar.nextFrame();
   Linus.createNPC(0,0,0,0);
   Linus.avatar.nextFrame();
   changePeanutsAvatar(Linus,"AvatarSucker");
   _root.nextFrame();
}
baseGround = 616;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Charlie Browns Yard";
roomNo = 353;
hasItems = false;
var savedClose = _root.popupClose.btnClose.onRelease;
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
