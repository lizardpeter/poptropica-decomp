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
function init()
{
   pushing = false;
   garbage.radius = garbage._width / 2;
   garbage.mass = 0.5;
   char.mass = 1;
   char.vx = char.speed;
   char.vy = char.vSpeed;
   pForces = {dx:0,dy:0,fx:0,fy:0};
   crushedSnowman = char.avatar.checkEvent("wimpy_crushedSnowman");
   enteredSchool = char.avatar.checkEvent("wimpy_enteredSchool");
   if(crushedSnowman != true)
   {
      hideManny();
      windowExit._visible = false;
   }
   garbage.init();
   garbageHit.dy = garbageHit._y - garbage._y;
   if(enteredSchool == true)
   {
      hideManny();
      bgVector.snowClip._visible = false;
      garbage._x = mannyTarget._x;
      garbage._y = schoolPlat._y;
   }
   else
   {
      frontExit._visible = false;
   }
   initSnowplow();
   initExits();
   initSnowPlatforms();
   _root.makeBackground();
   if(char.avatar.checkItem(comboPaperNum) == true)
   {
      comboPaper._visible = false;
   }
   else
   {
      comboPaper.funcName = "itemHit";
      comboPaper.item = comboPaperNum;
      comboPaper.id = "hit";
   }
}
function init2()
{
   if(crushedSnowman == true && enteredSchool == false)
   {
      _root.takeClick._visible = true;
      panChar = Manny;
      this.onPan = runManny;
      this.onEnterFrame = waitPan;
   }
   else
   {
      this.onEnterFrame = doUpdate;
   }
}
function initSnowplow()
{
   if(char.avatar.checkEvent("wimpy_fixedWipers") == true || char.avatar.checkEvent("wimpy_ateSalad") != true)
   {
      TruckDriver._visible = false;
      delete TruckDriver.onEnterFrame;
   }
   else
   {
      TruckDriver.interaction = "phrase";
      TruckDriver.talkyText = "The plow\'s windshield\nwipers are frozen! I can\'t drive\nlike this!";
   }
   if(char.avatar.checkEvent("wimpy_plowedLaundromat"))
   {
      plowPlatform._visible = false;
      bgVector.plow._visible = false;
   }
}
function useWiperFluid()
{
   function nextSay()
   {
      delete TruckDriver.sayFunction;
      _root.takeClick._visible = false;
      _root.manualSay(TruckDriver,"Find a way to measure four\nliters of wiper fluid and\nI\'ll get started.");
   }
   function startWiperGame()
   {
      delete TruckDriver.sayFunction;
      _root.popup("Wimpy/wiperFluid.swf",true,true);
   }
   if(TruckDriver._visible == false || Math.abs(char._x - TruckDriver._x) > 500)
   {
      _root.manualSay(char,"I don\'t know if anything\nhere needs this.");
      return undefined;
   }
   if(char.avatar.checkItem(liquidContainerNum) == true)
   {
      _root.takeClick._visible = true;
      TruckDriver.sayFunction = startWiperGame;
      _root.manualSay(TruckDriver,"I need to use exactly four liters\nof wiper fluid. Make sure to\npour the correct amount.");
   }
   else
   {
      _root.takeClick._visible = true;
      TruckDriver.sayFunction = nextSay;
      _root.manualSay(TruckDriver,"Thanks for the wiper fluid! But\nthe directions say you need\nto use exactly four liters.");
   }
}
function wiperGameWon()
{
   function nextSay()
   {
      TruckDriver.sayFunction = walkOut;
      _root.manualSay(TruckDriver,"I\'ll get back to work\nafter that.");
   }
   function walkOut()
   {
      char.avatar.deleteItem(wiperFluidNum);
      char.avatar.completeEvent("wimpy_fixedWipers");
      TruckDriver.Static = true;
      delete TruckDriver.sayFunction;
      delete TruckDriver.onPress;
      delete TruckDriver.onRollOver;
      _root.takeClick._visible = false;
      TruckDriver.interaction = "none";
      TruckDriver.clickTarget(leftLimit - 400,TruckDriver._y);
      _root.manualSay(char,"I wonder where Greg went.");
   }
   _root.closePopup();
   _root.takeClick._visible = true;
   TruckDriver.sayFunction = nextSay;
   _root.manualSay(TruckDriver,"I\'m going to hit the convenience\nstore for some coffee.");
}
function wiperGameLost()
{
   _root.closePopup();
}
function initSnowPlatforms()
{
   var _loc3_ = 0;
   var _loc2_ = this["snowPlat" + _loc3_];
   do
   {
      _loc2_.hasSnow = true;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["snowPlat" + _loc3_];
   }
   while(_loc2_ != null);
}
function initExits()
{
   leftExit.desc = ["AdGroundH13",750,418];
   leftExit.scale = 100;
   leftExit.labelText = "GO LEFT";
   leftExit.leftExit = ["WimpyMain",5296,1140];
   leftExit.rightExit = ["SchoolExterior",50,1266];
   rightExit.desc = ["AdGroundH38",40,600];
   rightExit.angle = 0;
   rightExit.scale = -100;
   rightExit.labelText = "GO RIGHT";
   rightExit.leftExit = ["SchoolExterior",4000,1266];
   rightExit.rightExit = ["LeisureTowers",106,834];
   windowExit.desc = ["SchoolInterior",2574,473];
   windowExit.angle = 360;
   windowExit.scale = 100;
   windowExit.labelText = "ENTER SCHOOL";
   frontExit.desc = ["SchoolInterior",2641,885];
   frontExit.angle = 360;
   frontExit.scale = 100;
   frontExit.labelText = "ENTER SCHOOL";
}
function initFootprints()
{
   Manny.footStagger = 1;
   Manny.footTimer = 0;
}
function waitPan()
{
   var _loc4_ = panChar._x;
   var _loc3_ = panChar._y;
   if(_loc4_ > rightLimit - 320)
   {
      _loc4_ = rightLimit - 320;
   }
   else if(_loc4_ < 320)
   {
      _loc4_ = 320;
   }
   if(_loc3_ < 240)
   {
      _loc3_ = 240;
   }
   else if(_loc3_ > downLimit - 240)
   {
      _loc3_ = downLimit - 240;
   }
   _loc4_ += _root.camera._x - 320;
   _loc3_ += _root.camera._y - 240;
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 400)
   {
      delete this.onEnterFrame;
      onPan();
   }
}
function runManny()
{
   function runWindow()
   {
      Manny.reachedTargetFunction = mannyEnterSchool;
      Manny.clickClipTarget(mannyTarget);
   }
   initFootprints();
   this.onEnterFrame = makeFootprint;
   Manny.canRun = true;
   Manny.runMaxSpeed = 10;
   Manny.reachedTargetFunction = runWindow;
   Manny.clickClipTarget(dumpsterHit);
}
function makeFootprint()
{
   if(Manny._y < baseGround && Manny.currentHit == null)
   {
      return undefined;
   }
   if(Manny.currentHit != null && Manny.currentHit._y > Manny._y)
   {
      return undefined;
   }
   var _loc1_;
   if(Manny.footTimer++ % 10 == 0)
   {
      _loc1_ = bg.attachMovie("MannyPrint","foot" + Manny.footTimer,bg.getNextHighestDepth());
      _loc1_._x = Manny._x;
      _loc1_._y = Manny._y + Manny.footStagger * 4;
      Manny.footStagger *= -1;
   }
}
function mannyEnterSchool()
{
   delete Manny.targetFunction;
   if(Manny.getDepth() > char.getDepth())
   {
      char.swapDepths(Manny);
   }
   Manny.isMasked = true;
   Manny.setMask(mannyMask);
   delete Manny.onPress;
   delete Manny.onRelease;
   delete Manny.onRollOver;
   Manny.baseGround = 856;
   Manny._x = 1900;
   Manny._y = Manny.baseGround;
   Manny.goingLeft = true;
   Manny.clickTarget(880,Manny.baseGround);
   mannyTarget.onEnterFrame = paceSchool;
   _root.camera.scene.panChar = char;
   _root.camera.scene.onPan = doResume;
   _root.camera.scene.onEnterFrame = waitPan;
}
function paceSchool()
{
   if(Manny.goingLeft == true)
   {
      if(Manny._x < 885)
      {
         Manny.clickTarget(2470,Manny.baseGround);
         Manny.goingLeft = false;
      }
   }
   else if(Manny._x > 2460)
   {
      Manny.clickTarget(880,Manny.baseGround);
      Manny.goingLeft = true;
   }
}
function doResume()
{
   _root.takeClick._visible = false;
   this.onEnterFrame = doUpdate;
}
function doUpdate()
{
   var _loc1_ = garbage._x - char._x;
   var _loc2_ = garbage._y - char._y;
   if(Math.abs(_loc1_) < garbage.radius && Math.abs(_loc2_) < 34 && char.speed * _loc1_ > 0)
   {
      if(_loc1_ > 0)
      {
         garbage._x = char._x + garbage.radius;
         char.pushRight = true;
         char._xscale = - char.charScale;
      }
      else
      {
         garbage._x = char._x - garbage.radius;
         char.pushLeft = true;
         char._xscale = char.charScale;
      }
      garbage.vx += char.speed - garbage.vx;
      char.speed *= 0.9;
   }
   char.vx = char.speed;
   char.vy = char.vSpeed;
   if(seesaw.doHit(char,pForces))
   {
      char._x += pForces.dx;
      char._y += pForces.dy;
      char.currentHit = seesaw;
   }
   else if(char.currentHit == seesaw)
   {
      char.platformOff();
   }
   garbageHit._x = garbage._x;
   garbageHit._y = garbage._y + garbageHit.dy;
}
function hideManny()
{
   Manny._visible = false;
   delete Manny.onEnterFrame;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadWimpyChars([Manny,TruckDriver]);
}
function initWimpyChars()
{
   Manny.createNPC(840,2460,0,0);
   Manny.avatar.nextFrame();
   Manny.highJump = -30;
   Manny.checkHits = true;
   Manny.Static = true;
   TruckDriver.createNPC(100,100,0,0);
   TruckDriver.avatar.nextFrame();
   loadSharedContent();
}
baseGround = 1270;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "School Exterior";
roomNo = 426;
var isOutdoor = true;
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
var pForces;
var pushing;
var onPan;
var enteredSchool;
var crushedSnowMan;
