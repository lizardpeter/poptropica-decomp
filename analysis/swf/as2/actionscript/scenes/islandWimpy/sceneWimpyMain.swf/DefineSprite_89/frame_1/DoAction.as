function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWimpy/assets/sharedContent.swf");
}
function loadWimpyChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandWimpy/assets/" + charList[_loc2_]._name + ".swf";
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
   _root.blankNPC(char1);
   loadWimpyChars([Greg,LittleKidSled,Manny,Teen1,Teen2,Teen3,BillyMom,Billy]);
}
function initWimpyChars()
{
   Greg.createNPC(200,200,0,0);
   Greg.avatar.nextFrame();
   LittleKidSled.createNPC(200,200,0,0);
   LittleKidSled.avatar.nextFrame();
   Manny.createNPC(0,0,0,0);
   Manny.avatar.nextFrame();
   Teen1.createNPC(200,200,0,0);
   Teen1.avatar.nextFrame();
   Teen2.createNPC(200,200,0,0);
   Teen2.avatar.nextFrame();
   Teen3.createNPC(200,200,0,0);
   Teen3.avatar.nextFrame();
   BillyMom.createNPC(0,0,0,0);
   BillyMom.avatar.nextFrame();
   BillyMom.isMasked = true;
   Billy.createNPC(0,0,0,0);
   Billy.avatar.nextFrame();
   Billy.isMasked = true;
   loadSharedContent();
}
function init()
{
   _root.checkNPCFriend(char1);
   carrot._visible = false;
   bigWheel._visible = false;
   Manny._visible = false;
   setStart();
   Greg._visible = false;
   trace("non-member block active: " + nonMemberBlockActive);
   if(nonMemberBlockActive && char.avatar.checkEvent("wimpy_crushedSnowman"))
   {
      setNonMemberBlock();
   }
   if(char.avatar.checkEvent("wimpy_gotCarrot"))
   {
      destroySnowman();
   }
   else if(char.avatar.checkEvent("wimpy_crushedSnowman"))
   {
      destroySnowman();
      setCarrot();
   }
   else if(char.avatar.checkEvent("wimpy_sawMannyOnBigWheel"))
   {
      setMannyChase();
   }
   else if(!char.avatar.checkEvent("wimpy_givenMission"))
   {
      Greg._visible = true;
   }
   if(!char.avatar.checkItem(bigWheelNum) && char.avatar.checkEvent("wimpy_sawMannyOnBigWheel"))
   {
      setBigWheel();
   }
   if(char.avatar.checkEvent("wimpy_usedClassicalMusic"))
   {
      if(char.avatar.checkEvent("wimpy_watchedTeensWalk"))
      {
         Teen1._visible = Teen2._visible = Teen3._visible = false;
      }
      else
      {
         showTeensWalk = true;
         char.avatar.completeEvent("wimpy_watchedTeensWalk");
      }
   }
   startNotes();
}
function init2()
{
   if(showTeensWalk)
   {
      createEmptyMovieClip("TeensCheck",getNextHighestDepth());
      TeensCheck.wait = 0;
      TeensCheck.onEnterFrame = function()
      {
         this.wait += 2;
         if(this.wait == 10 || this.wait == 20 || this.wait == 30)
         {
            teen = this._parent["Teen" + this.wait / 10];
            delete teen.onRollOver;
            delete teen.onPress;
            teen.clickClipTarget(exitRight);
            teen.reachedTargetFunction = function()
            {
               this._visible = false;
               delete this.onEnterFrame;
            };
         }
         else if(this.wait > 30)
         {
            delete this.onEnterFrame;
         }
      };
   }
}
function startNotes()
{
   var nNum = 1;
   notesContainer.onEnterFrame = function()
   {
      var _loc2_;
      var _loc1_;
      if(cdVolume > 0.1)
      {
         _loc2_ = Math.floor(20 - 10 * cdVolume);
         if(nNum % _loc2_ == 0)
         {
            notesContainer.attachMovie("note","n" + nNum,notesContainer.getNextHighestDepth());
            _loc1_ = notesContainer["n" + nNum];
            _loc1_.gotoAndStop(randRange(1,3));
            _loc1_._x = 0;
            _loc1_._y = 0;
            _loc1_._xscale = _loc1_._yscale = 100 * cdVolume;
            _loc1_.vx = randRange(-2,-4);
            _loc1_.vy = randRange(-1,-4);
            _loc1_.rot = randRange(-1,1);
            _loc1_.onEnterFrame = moveNote;
         }
         nNum++;
      }
   };
}
function moveNote()
{
   if(this._alpha > 0)
   {
      this._alpha -= 2;
      this._rotation += this.rot;
      this._xscale += 3 * cdVolume + 1;
      this._yscale += 3 * cdVolume + 1;
      this._x += this.vx;
      this._y += this.vy;
   }
   else
   {
      this.removeMovieClip();
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
function setStart()
{
   Greg.interaction = "chat";
   Greg.q1 = "What\'s going on?";
   Greg.a1 = "You\'ve gotta help me find my\nlittle brother, Manny! I was\nsupposed to watch him\nwhile Mom was at work!";
   Greg.q2 = "Where did you\nlast see him?";
   Greg.a2 = "He was at my house,\nbut he must\'ve escaped\nor something!";
   Greg.q3 = "Where do you think\nhe might be?";
   Greg.a3 = "I don\'t know... maybe we\nshould go back to the house\nand look for clues!";
   Greg.askFunction3 = function()
   {
      _root.takeClick._visible = true;
   };
   Greg.chatFunction3 = function()
   {
      char.avatar.completeEvent("wimpy_givenMission");
      Greg.canRun = true;
      Greg.runMaxSpeed = 12;
      Greg.clickClipTarget(GregTarget);
      _root.takeClick._visible = false;
      delete Greg.onRollOver;
      delete Greg.onPress;
      Greg.reachedTargetFunction = function()
      {
         Greg._visible = false;
      };
   };
   LittleKidSled.interaction = "none";
   LittleKidSled.targetFunction = function()
   {
      this.action("wipeNose");
   };
   Teen1.interaction = "phrase";
   Teen1.talkyText = "Take a hike, runt.";
   Teen2.interaction = "phrase";
   Teen2.talkyText = "Scram!";
   Teen3.interaction = "phrase";
   Teen3.talkyText = "Go find someone your\nown age to hang out with!";
   BillyMom.interaction = "phrase";
   BillyMom.talkyText = "I hate snow days. I don\'t\nget any time to myself!";
   Billy.interaction = "phrase";
   Billy.talkyText = "It\'s a snow day! Yahoo!";
   createEmptyMovieClip("BillyCheck",getNextHighestDepth());
   BillyCheck.onEnterFrame = function()
   {
      if(!Billy.engaged && Billy.charState != "action" && Math.random() * 90 < 1)
      {
         Billy.action("building");
      }
   };
}
function setMannyChase()
{
   Manny._visible = true;
   Manny.interaction = "none";
   Manny.canRun = true;
   delete Manny.onRollOver;
   delete Manny.onPress;
   Manny.platformHit = char.platformHit;
   platformArray = [p0,p1,p2,p3,p4,p5,p6,snowman];
   curPlatformNum = 0;
   Manny.checkHits = true;
   createEmptyMovieClip("chaseCheck",getNextHighestDepth());
   chaseCheck.onEnterFrame = function()
   {
      dx = char._x - Manny._x;
      dy = char._y - Manny._y;
      d = Math.sqrt(dx * dx + dy * dy);
      if(d < 130 && Manny.currentHit == platformArray[curPlatformNum] && Manny.charState == "stand")
      {
         if(Manny.currentHit == p6 && Manny.currentHit != char.currentHit)
         {
            return undefined;
         }
         curPlatformNum++;
         Manny.clickClipTarget(platformArray[curPlatformNum]);
         if(platformArray[curPlatformNum] == snowman)
         {
            char.speed = 0;
            char.mouseFollow = false;
            char.airControl = false;
            _root.takeClick._visible = true;
            Manny.reachedTargetFunction = function()
            {
               Manny._visible = false;
               delete chaseCheck.onEnterFrame;
               _root.takeClick._visible = false;
               char.avatar.completeEvent("wimpy_crushedSnowman");
               destroySnowman();
               setCarrot();
               trace("non-member block active: " + nonMemberBlockActive);
               if(nonMemberBlockActive)
               {
                  checkNonMemberBlock();
               }
            };
         }
      }
   };
}
function destroySnowman()
{
   snowman.nextFrame();
   changeWimpyAvatar(Billy,"AvatarCrying");
   Billy.talkyText = "Waahhh!";
   BillyMom.talkyText = "You and that preschooler crushed\nlittle Billy\'s snowman!";
   changeWimpyEyes(BillyMom,"EyesAngry");
}
function setCarrot()
{
   carrot._visible = true;
   carrot.item = carrotNum;
   carrot.id = "hit";
   carrot.funcName = "itemHit";
   carrot.getItemFunction = function()
   {
      char.avatar.completeEvent("wimpy_gotCarrot");
      _root.takeClick._visible = true;
      getFunction = function()
      {
         delete getFunction;
         panChar = BillyMom;
         _root.manualSay(BillyMom,"I guess you can have it\nsince little Billy\'s\nsnowman is destroyed!");
         BillyMom.sayFunction = function()
         {
            delete this.sayFunction;
            panChar = char;
            _root.takeClick._visible = false;
         };
      };
   };
}
function setBigWheel()
{
   bigWheel._visible = true;
   bigWheel.item = bigWheelNum;
   bigWheel.id = "hit";
   bigWheel.funcName = "itemHit";
}
function checkNonMemberBlock()
{
   if(_root.isActiveMember())
   {
      return undefined;
   }
   setNonMemberBlock();
   _root.popup("Wimpy/nonMemberBlock.swf",true);
}
function setNonMemberBlock()
{
   if(_root.isActiveMember())
   {
      return undefined;
   }
   createEmptyMovieClip("nonMemberLeftBlockClip",getNextHighestDepth());
   createEmptyMovieClip("nonMemberRightBlockClip",getNextHighestDepth());
   nonMemberLeftBlockClip._x = 500;
   nonMemberRightBlockClip._x = 5000;
   nonMemberLeftBlockClip._y = nonMemberRightBlockClip._y = baseGround;
   exitLeft.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      char.clickClipTarget(nonMemberLeftBlockClip);
   };
   exitRight.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      char.clickClipTarget(nonMemberRightBlockClip);
   };
   nonMemberLeftBlockClip.targetFunction = nonMemberRightBlockClip.targetFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("Wimpy/nonMemberBlock.swf",true);
   };
}
var nonMemberBlockActive = true;
baseGround = 1140;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 418;
isOutdoor = true;
addressBookNum = 280;
journalPageNum = 281;
comboPaperNum = 282;
carrotNum = 283;
gameGuideNum = 284;
wiperFluidNum = 285;
shovelNum = 286;
joshieCardNum = 287;
leafBlowerNum = 288;
bingoTrollNum = 289;
classicalMusicNum = 290;
liquidContainerNum = 291;
bigWheelNum = 292;
twistedGameNum = 293;
medallionNum = 1018;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
var cdVolume = 0.5;
