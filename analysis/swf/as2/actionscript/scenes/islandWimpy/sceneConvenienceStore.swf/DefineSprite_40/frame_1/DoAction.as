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
   loadWimpyChars([Clerk,TruckDriver,Teen1,Teen2,Teen3]);
}
function initWimpyChars()
{
   Clerk.createNPC(0,0,0,0);
   Clerk.avatar.nextFrame();
   TruckDriver.createNPC(0,0,0,0);
   TruckDriver.avatar.nextFrame();
   changeWimpyAvatar(TruckDriver,"AvatarCoffee");
   Teen1.createNPC(100,100,0,0);
   Teen1.avatar.nextFrame();
   Teen2.createNPC(0,0,0,0);
   Teen2.avatar.nextFrame();
   Teen3.createNPC(100,0,0,0);
   Teen3.avatar.nextFrame();
   Teen1.isMasked = true;
   Teen2.isMasked = true;
   Teen3.isMasked = true;
   loadSharedContent();
}
function init()
{
   Clerk.interaction = "phrase";
   Clerk.talkyText = "Those teens are ruining my business!\nThey drive the customers away, and\nthey don\'t buy anything!";
   TruckDriver.interaction = "phrase";
   TruckDriver.sayFunction = function()
   {
      TruckDriver.action("sip");
   };
   TruckDriver.talkyText = "I\'m going to take my time with this coffee...\nit\'s cold out there!";
   if(char.avatar.checkItem(wiperFluidNum))
   {
      setTeensOff();
   }
   else
   {
      wiperFluid.onRollOver = _root.useArrow;
      wiperFluid.onPress = clickWiperFluid;
   }
   if(char.avatar.checkEvent("wimpy_fixedWipers"))
   {
      setTeensOff();
   }
   cdPlayer.onRollOver = _root.useArrow;
   cdPlayer.onPress = clickCDPlayer;
   if(!char.avatar.checkEvent("wimpy_fixedWipers"))
   {
      TruckDriver._visible = false;
   }
   startNotes();
}
function init2()
{
}
function setTeensOff()
{
   wiperFluid._visible = false;
   Clerk.talkyText = "Thanks for getting rid of those teens!";
   Clerk.avatar.head.eyes.gotoAndStop("happy");
   delete Clerk.avatar.head.eyes.onEnterFrame;
   Teen1._visible = false;
   Teen2._visible = false;
   Teen3._visible = false;
}
function clickWiperFluid()
{
   Clerk.sayFunction = function()
   {
      panChar = char;
      Clerk._xscale *= -1;
      _root.takeClick._visible = false;
      delete this.sayFunction;
   };
   Clerk._xscale *= -1;
   _root.takeClick._visible = true;
   panChar = Clerk;
   _root.manualSay(Clerk,"If you want that, I\'ll give it\nto you free. All you need to do is drive\nthose teens away from my store!");
}
function clickCDPlayer()
{
   _root.popup("Wimpy/cdPlayer.swf",true,true);
}
function setCDVolume(vol)
{
   _root.popupClip.onRollOver = _root.popupClose.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 20)
      {
         _root.popupClose.btnClose.onRelease();
         cdVolume = vol / 265;
         if(char.avatar.checkEvent("wimpy_usedClassicalMusic"))
         {
            if(!char.avatar.checkItem(wiperFluidNum))
            {
               if(!char.avatar.checkEvent("wimpy_fixedWipers"))
               {
                  if(vol > 245)
                  {
                     removeTeens();
                  }
               }
            }
         }
         delete onEnterFrame;
      }
   };
}
function removeTeens()
{
   Clerk.onEnterFrame = function()
   {
      if(!Teen1.onEnterFrame & !Teen2.onEnterFrame & !Teen3.onEnterFrame)
      {
         Clerk.sayFunction = function()
         {
            _root.pickedItem = wiperFluidNum;
            _root.popup("getcard.swf");
            char.avatar.getItem(wiperFluidNum);
            wiperFluid._visible = false;
            _root.takeClick._visible = false;
            Clerk.talkyText = "Thanks for getting rid of those teens!";
            delete this.sayFunction;
         };
         Clerk.avatar.head.eyes.gotoAndStop("happy");
         delete Clerk.avatar.head.eyes.onEnterFrame;
         _root.manualSay(Clerk,"Thanks for getting rid of those teens!\nYou can have this now!");
         delete this.onEnterFrame;
      }
   };
   Teen1.onEnterFrame = moveTeen;
   Teen2.onEnterFrame = moveTeen;
   Teen3.onEnterFrame = moveTeen;
   Teen1._xscale = 100;
   Teen2._xscale = 100;
   Teen3._xscale = 100;
   Teen1.action("walk");
   Teen2.action("walk");
   Teen3.action("walk");
   _root.takeClick._visible = true;
}
function moveTeen()
{
   if(this._x > -200)
   {
      this._x -= 4;
   }
   else
   {
      delete this.onEnterFrame;
   }
}
function useClassicalMusic()
{
   if(char.avatar.checkEvent("wimpy_usedClassicalMusic"))
   {
      _root.manualSay(char,"There\'s no reason to use the CD here.");
   }
   else
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(cdTarget);
      cdTarget.targetFunction = function()
      {
         char._xscale = 100;
         _root.pickedItem = classicalMusicNum;
         _root.giveTarget = char;
         _root.popup("givecard.swf");
         char.giveFunction = function()
         {
            cd.play();
            char.avatar.deleteItem(classicalMusicNum);
            char.avatar.completeEvent("wimpy_usedClassicalMusic");
            _root.takeClick._visible = false;
            if(265 * cdVolume > 245)
            {
               removeTeens();
            }
         };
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
   if(this._xscale < 400 * cdVolume)
   {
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
function getCDVolume()
{
   return cdVolume;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 435;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Convenience Store";
roomNo = 419;
var cdVolume = 0.5;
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
_root.loadSceneChars(0);
