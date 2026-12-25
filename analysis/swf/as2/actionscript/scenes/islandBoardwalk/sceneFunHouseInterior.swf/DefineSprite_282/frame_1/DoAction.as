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
   loadWimpyChars([FregleyMom,BallKid1,BallKid2,BallKid3]);
}
function initWimpyChars()
{
   FregleyMom.createNPC(0,0,0,0);
   FregleyMom.avatar.nextFrame();
   FregleyMom._xscale *= -1;
   FregleyMom.isMasked = true;
   BallKid1.createNPC(0,0,0,0);
   BallKid1.avatar.nextFrame();
   BallKid1.isMasked = true;
   BallKid2.createNPC(0,0,0,0);
   BallKid2.avatar.nextFrame();
   BallKid2.isMasked = true;
   BallKid3.createNPC(0,0,0,0);
   BallKid3.avatar.nextFrame();
   BallKid3._xscale *= -1;
   BallKid3.isMasked = true;
   loadSharedContent();
}
function init()
{
   setMirrors();
   setMomLooking();
   setPoolWalking();
   if(char.avatar.checkEvent("boardwalk_foundFregley"))
   {
      setFoundFregley();
   }
   else if(char.avatar.checkItem(rabbitFootNum))
   {
      setRowleyStuck();
   }
   else if(char.avatar.checkItem(fakeVomitNum) || char.avatar.checkEvent("boardwalk_usedVomit"))
   {
      setStart();
   }
   else if(char.avatar.checkEvent("boardwalk_sawBill"))
   {
      setRowleyPlaying();
   }
   else
   {
      setStart();
   }
}
function init2()
{
}
function setStart()
{
   setBallKids();
   hideStandingKids();
   Rowley._visible = false;
}
function setRowleyPlaying()
{
   setBallKids();
   hideStandingKids();
   Rowley.onRollOver = _root.useArrow;
   Rowley.onRelease = function()
   {
      _root.manualSay(char,"Isn\'t he a little big\nto be playing in there?");
   };
}
function setRowleyStuck()
{
   rowleyIsStuck = true;
   Kids._visible = false;
   Rowley._xscale = Rowley._yscale = 100;
   Rowley._x = 668;
   Rowley._y = 363;
   Rowley.gotoAndPlay("stuck");
   Rowley.onRollOver = _root.useArrow;
   Rowley.onRelease = function()
   {
      char.clickClipTarget(oilTarget);
   };
   oilTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.manualSay(char,"I\'ll need something slippery\nto get him unstuck.");
   };
   BallKid1.interaction = "phrase";
   BallKid1.talkyText = "That big kid is\nruining our fun!";
   BallKid2.interaction = "phrase";
   BallKid2.talkyText = "There\'s a big kid\nstuck in the slide!";
   BallKid3.interaction = "phrase";
   BallKid3.talkyText = "Can you get that big\nkid out of the slide?";
}
function setFoundFregley()
{
   setStart();
   FregleyMom._visible = false;
}
function setMomLooking()
{
   Fregley._visible = false;
   FregleyMom.interaction = "phrase";
   FregleyMom.talkyText = "I lost my son, but I\'m pretty\nsure he\'s in here somewhere.";
}
function hideStandingKids()
{
   BallKid1._visible = BallKid2._visible = BallKid3._visible = false;
   delete BallKid1.onEnterFrame;
   delete BallKid2.onEnterFrame;
   delete BallKid3.onEnterFrame;
}
function setBallKids()
{
   Kids.onRollOver = _root.useArrow;
   Kids.onRelease = function()
   {
      _root.manualSay(char,"Looks like they\'re having fun.");
   };
}
function useSuntanLotion()
{
   if(char.avatar.checkEvent("boardwalk_foundFregley"))
   {
      _root.manualSay(char,"I already used the suntan\nlotion to get Rowley unstuck.");
      return undefined;
   }
   if(char._x > 1100 || char._y > 607 || !rowleyIsStuck)
   {
      _root.manualSay(char,"There\'s no point in\nusing it right here.");
      return undefined;
   }
   char.clickClipTarget(oilTarget);
   oilTarget.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char._xscale = char.charScale;
      char.action("place");
      placeFunction = function()
      {
         _root.pickedItem = suntanLotionNum;
         _root.giveTarget = char;
         _root.popup("givecard.swf");
         delete placeFunction;
         char.giveFunction = function()
         {
            delete char.giveFunction;
            Rowley.sliding = true;
            Rowley.gotoAndPlay("slide");
         };
      };
   };
}
function startSlidePan()
{
   savedPanMax = _root.panMax;
   _root.panMax = 8;
   panChar = Fregley;
   emptyPool();
   Fregley._visible = true;
   Rowley._x = 1420;
   Rowley._y = 1002;
   Rowley._xscale = Rowley._yscale = 82;
   Rowley._xscale *= -1;
   Rowley.gotoAndPlay("ballpit");
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 50)
      {
         delete onEnterFrame;
         doBallSplash();
      }
   };
}
function emptyPool()
{
   poolBack._visible = false;
   pool.nextFrame();
   poolWall1.id = null;
   poolWall2.id = null;
   poolPlatform.id = null;
   delete poolPlatform.onEnterFrame;
}
function doBallSplash()
{
   i = 1;
   while(i <= 15)
   {
      ball = balls.attachMovie("Ball","ball" + i,i);
      ball.gotoAndStop(Math.ceil(Math.random() * ball._totalframes));
      ball._x = Fregley._x + Math.random() * 100;
      ball._y = Fregley._y;
      ball.vx = (ball._x - Fregley._x) / 10 + 2;
      ball.vy = Math.random() * 20 - 40;
      ball.ground = baseGround - Math.random() * 20;
      ball.onEnterFrame = moveBall;
      i++;
   }
   Rowley.bx = Rowley._x;
   Rowley._x -= 150;
   Rowley.onEnterFrame = function()
   {
      this._x += (this.bx - this._x) / 10;
   };
   Fregley.by = Fregley._y;
   Fregley._y += 100;
   Fregley.onEnterFrame = function()
   {
      this._y += (this.by - this._y) / 20;
   };
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         findFregley();
      }
   };
}
function moveBall()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y >= this.ground)
   {
      this._y = this.ground;
      this.vy *= -0.5;
   }
   if(this._x > rightLimit)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
}
function findFregley()
{
   _root.panMax = savedPanMax;
   panChar = FregleyMom;
   char.clickClipTarget(splashTarget);
   splashTarget.targetFunction = function()
   {
      char._xscale = char.charScale;
   };
   changeWimpyMouth(FregleyMom,"MouthHappy");
   _root.manualSay(FregleyMom,"You found my\ndarling Fregley!");
   FregleyMom.sayFunction = function()
   {
      _root.manualSay(FregleyMom,"You deserve a reward.\nHere, take Fregley\'s\nleftover fish sticks.");
      FregleyMom.sayFunction = function()
      {
         char.avatar.getItem(fishSticksNum);
         char.avatar.completeEvent("boardwalk_foundFregley");
         _root.pickedItem = fishSticksNum;
         _root.popup("getcard.swf");
         delete this.sayFunction;
         setThanks();
         panChar = char;
         _root.takeClick._visible = false;
      };
   };
}
function setThanks()
{
   FregleyMom.talkyText = "Thank you for finding\nmy darling Fregley!";
   BallKid1.talkyText = "Great, now there\'s another\nbig kid in the balls!";
   BallKid2.talkyText = "Thanks for your help.";
   BallKid3.talkyText = "Now there\'s someone else in\nthe way. Thanks for nothing!";
   Fregley.onRollOver = _root.useArrow;
   Fregley.onRelease = function()
   {
      _root.manualSay(char,"I wonder how long he\nwas under there.");
   };
   Rowley.onRollOver = _root.useArrow;
   Rowley.onRelease = function()
   {
      _root.manualSay(char,"That lotion worked well.");
   };
}
function setPoolWalking()
{
   pool.nextDepth = 0;
   poolWall1.id = null;
   poolWall2.id = null;
   poolPlatform.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         if(Math.abs(char.speed) > 1 && Math.random() < 0.5)
         {
            addWalkingBall();
         }
         if(char.getDepth() > pool.getDepth())
         {
            char.swapDepths(pool);
            poolWall1.id = "hit";
            poolWall2.id = "hit";
         }
      }
      else if(char.getDepth() < pool.getDepth())
      {
         char.swapDepths(pool);
         poolWall1.id = null;
         poolWall2.id = null;
      }
   };
}
function addWalkingBall()
{
   pool.nextDepth++;
   ball = pool.attachMovie("Ball","ball" + pool.nextDepth,pool.nextDepth);
   ball.gotoAndStop(Math.ceil(Math.random() * ball._totalframes));
   ball._x = char._x - poolBack._x;
   ball._y = char._y - poolBack._y - 20;
   ball.vx = char.speed + Math.random() * 6 - 3;
   ball.vy = Math.random() * 4 - 12;
   ball.ground = ball._y;
   ball.onEnterFrame = moveWalkingBall;
}
function moveWalkingBall()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > this.ground)
   {
      this.removeMovieClip();
   }
}
function setMirrors()
{
   i = 1;
   while(i <= 3)
   {
      mirrorMask = this["mirrorMask" + i];
      mirrorClip = createEmptyMovieClip("mirrorClip" + i,getNextHighestDepth());
      mirrorClip._xscale = mirrorMask._xscale;
      mirrorClip._yscale = mirrorMask._yscale;
      mirrorClip.swapDepths(mirrorMask);
      mirrorClip._x = mirrorMask._x;
      mirrorClip._y = mirrorMask._y;
      mirrorClip.charMatrix = new flash.geom.Matrix();
      mirrorClip.charBitmap = new flash.display.BitmapData(mirrorMask._width + 20,mirrorMask._height + 20,true,16777215);
      mirrorClip.charMatrix.translate(- mirrorClip._x + 40,- mirrorClip._y - 30 + (100 - mirrorClip._yscale) * 2);
      mirrorClip.attachBitmap(mirrorClip.charBitmap,1);
      mirrorClip._alpha = 35;
      mirrorClip.setMask(mirrorMask);
      mirrorClip.onEnterFrame = function()
      {
         mirrors._visible = false;
         this._visible = false;
         this.charBitmap.draw(this._parent,this.charMatrix);
         mirrors._visible = true;
         this._visible = true;
      };
      i++;
   }
}
baseGround = 1040;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fun House Interior";
roomNo = 659;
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
_root.makeBackground();
_root.loadSceneChars(0);
