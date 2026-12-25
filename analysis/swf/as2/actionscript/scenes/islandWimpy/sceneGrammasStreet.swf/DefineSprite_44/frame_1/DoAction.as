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
   car.Gramma.interaction = "phrase";
   loadWimpyChars([car.Gramma]);
}
function initWimpyChars()
{
   car.Gramma.createNPC(0,0,0,0);
   car.Gramma.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   laundromatExit._visible = false;
   if(char.avatar.checkEvent("wimpy_plowedLaundromat"))
   {
      setPlowedLaundromat();
   }
   else if(char.avatar.checkEvent("wimpy_shoveledDrive"))
   {
      setShoveledDrive();
   }
   _root.makeBackground();
   doorBlock.onPress = function()
   {
      _root.manualSay(char,"There\'s too much snow\nto get inside!");
   };
   doorBlock.onRollOver = _root.useArrow;
}
function init2()
{
   car._visible = false;
   this.createEmptyMovieClip("exhaustContainer",2000);
}
function setShoveledDrive()
{
   bgVector.gotoAndStop(2);
}
function setPlowedLaundromat()
{
   laundromatExit._visible = true;
   doorBlock._visible = false;
   bgVector.gotoAndStop(3);
}
function useShovel()
{
   if(char.avatar.checkEvent("wimpy_shoveledDrive"))
   {
      _root.manualSay(char,"There\'s no reason to use the shovel here.");
   }
   else
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(drivewayTarget);
      drivewayTarget.targetFunction = function()
      {
         _root.takeClick._visible = false;
         _root.popup("Wimpy/shovelSnow.swf",true,true,true);
      };
   }
}
function winShovelSnow()
{
   char.avatar.completeEvent("wimpy_shoveledDrive");
   init();
   startExhaust();
   car._visible = true;
   car._visible = true;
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
         _root.takeClick._visible = true;
         car.Gramma.coordinates.x = 20;
         car.Gramma.coordinates.y = 0;
         car.Gramma.localToGlobal(car.Gramma.coordinates);
         car.Gramma.talkHeight = 170;
         _root.manualSay(car.Gramma,"I\'ll look for Manny soon...\nbut first, I want to catch the Early Bird\ngame of Bingo at Leisure Towers!");
         car.Gramma.sayFunction = function()
         {
            carVX = 0;
            car.onEnterFrame = function()
            {
               if(car._x < 1800)
               {
                  if(carVX < 20)
                  {
                     carVX++;
                  }
                  car._x += carVX;
               }
               else
               {
                  car._visible = false;
                  _root.takeClick._visible = false;
                  delete drivewayTarget.onEnterFrame;
                  delete this.onEnterFrame;
               }
            };
            delete this.sayFunction;
         };
         delete onEnterFrame;
      }
   };
}
function loseShovelSnow()
{
   _root.popupClose.btnClose.onRelease();
}
function startExhaust()
{
   var eNum = 1;
   drivewayTarget.onEnterFrame = function()
   {
      var _loc1_;
      if(eNum % 2 == 0)
      {
         exhaustContainer.attachMovie("exhaust","e" + eNum,exhaustContainer.getNextHighestDepth());
         _loc1_ = exhaustContainer["e" + eNum];
         _loc1_.gotoAndStop(randRange(1,2));
         _loc1_._x = car._x - 200;
         _loc1_._y = car._y + 58;
         _loc1_._xscale = _loc1_._yscale = 1;
         _loc1_.vx = randRange(-8,-11);
         _loc1_.vy = randRange(1,-2);
         _loc1_.rot = randRange(1,5);
         _loc1_.onEnterFrame = moveExhaust;
      }
      eNum++;
   };
}
function moveExhaust()
{
   if(this._xscale < 100)
   {
      this._rotation -= this.rot;
      this._xscale += 3;
      this._yscale += 3;
      this._alpha -= 3;
      if(this.vx < -1)
      {
         this.vx += 0.4;
      }
      if(this.vy > -5)
      {
         this.vy -= 0.4;
      }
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
baseGround = 1015;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Grammas Street";
roomNo = 423;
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
_root.loadSceneChars(0);
