function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content", fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   if(!char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete") && !char.avatar.checkItem(1025))
   {
      char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 0, "open", "astroPrincess", "VCkatya", 1, 1, "VCkatya", "VCkatya", 1, 1, 1, 1);
      char1.avatar.nextFrame();
      char1.checkHits = true;
      char1.baseGround = baseGround;
      char1.ground = baseGround;
      char1.canRun = true;
      char1.maxSpeed = char1.runMaxSpeed;
      char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16777215, 0, "open", "VCdracula", "VCdracula", 1, "VCdracula", "vampire", "vampire", "VCdracula", 1, "vampire", 1);
      char2.avatar.nextFrame();
      char2.checkHits = true;
      char2._visible = false;
   }
   else
   {
      char1._visible = false;
      char2._visible = false;
   }
   _root.nextFrame();
}
function init() /*: 4 */
{
   block._visible = false;
   darkFade._alpha = 0;
   darkFade._visible = false;
   if(!char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete") && !char.avatar.checkItem(1025))
   {
      code.castle.CastleRun.__scene = this;
      code.castle.CastleRun.runPoints = 18;
      code.castle.CastleRun.runner = {char: char1, currentPoint: 0, maxPoint: 18};
      code.castle.CastleRun.chaser = {char: char2, currentPoint: 0, maxPoint: 16};
      code.castle.CastleRun.player = char;
   }
}
function init2() /*: 7 */
{
   chambersExit._visible = false;
   if(!char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete") && !char.avatar.checkItem(1025))
   {
      bat._visible = false;
      _root.takeClick._visible = true;
      var dropSyringe = false;
      char1._xscale = -100;
      breakWindow();
      char.avatar.onEnterFrame = function()
      {
         if(char.vSpeed <= 0 && dropSyringe == false)
         {
            syringe.play();
            dropSyringe = true;
         }
         if(char.vSpeed <= 0 && char.charState == "stand")
         {
            delete char.avatar.onEnterFrame;
            char.action("dizzy");
         }
      };
      char1.avatar.onEnterFrame = function()
      {
         if(char1.vSpeed <= 0 && char1.charState == "stand")
         {
            delete char1.avatar.onEnterFrame;
            char1.action("dizzy");
            _global.setTimeout(Delegate.create(this, Sequence1), 1600);
         }
      };
      fallHit.onEnterFrame = function() /*: 5 */
      {
         if(this.hitTest(char) && shotBram == false)
         {
            delete fallHit.onEnterFrame;
            darkFade._visible = true;
            com.greensock.TweenLite.to(darkFade, 1, {_alpha: 100, onComplete: ReloadScene, onCompleteParams: ["You have fallen!"]});
         }
      };
   }
   else
   {
      bat._visible = false;
      if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
      {
         _root.trc("DAY 2");
         day2content.CharIntoBat();
         chambersExit._visible = true;
         chambersExit.desc = ["CountsChamber", 558, 600];
         chambersExit.labelText = "ENTER";
         chambersExit.angle = 360;
         chambersExit.onRelease = function()
         {
            day2content.ExitBat(this);
         };
      }
   }
}
function ReloadScene($reason)
{
   loseText = $reason;
   retryText = "TRY AGAIN";
   quitText = "GIVE UP";
   cantQuit = true;
   doRetry = function()
   {
      char.loadScene(_root.desc, 1386, 1820, _root.island);
   };
   doQuit = function()
   {
   };
   _root.popup("Vampire/loseScreen.swf");
}
function Sequence1()
{
   function GetSyringe()
   {
      char1.action("place");
      _global.setTimeout(Delegate.create(this, ReadyRun), 1000);
   }
   function ReadyRun()
   {
      _root.manualSay(char1, "I've got the syringe!\nLet's go!");
      char1.sayFunction = function()
      {
         delete char1.sayFunction;
         char.action("stand");
         _root.takeClick._visible = false;
         StartRun();
      };
   }
   char1.action("stand");
   _global.setTimeout(Delegate.create(this, GetSyringe), 1000);
}
function StartRun()
{
   delete char1.onRollOver;
   delete char1.onRelease;
   delete char1.onPress;
   delete char2.onRollOver;
   delete char2.onRelease;
   delete char2.onPress;
   code.castle.CastleRun.NextPoint(code.castle.CastleRun.runner);
}
function useGarlic()
{
   garlicEmitter.Emit();
   _root.manualSay(char, "Whew... garlicky!");
}
function ReadyBram()
{
   bramHit.onEnterFrame = function()
   {
      if(this.hitTest(char) && char.charState == "stand")
      {
         delete bramHit.onEnterFrame;
         EnterBram();
      }
   };
}
function EnterBram()
{
   function BramSpeak()
   {
      _root.manualSay(char2, "My dear Annabelle!\nWhy do you run!?");
      char2.sayFunction = function()
      {
         panChar = char1;
         char1._xscale = -100;
         char._xscale = -100;
         _root.manualSay(char1, "Darn! Don't let him catch me!\nKeep up and use the garlic to\nkeep him away from me!");
         char1.sayFunction = function()
         {
            delete char1.sayFunction;
            panChar = char2;
            _root.manualSay(char2, "Come back my sweet!");
            char2.sayFunction = function()
            {
               delete char2.sayFunction;
               _global.setTimeout(Delegate.create(this, BramRunning), 1000);
               code.castle.CastleRun.NextPoint(code.castle.CastleRun.chaser);
            };
         };
      };
   }
   _root.takeClick._visible = true;
   char2.baseGround = baseGround;
   char2.ground = baseGround;
   char2.canRun = true;
   char2.maxSpeed = char2.runMaxSpeed;
   char2._visible = true;
   panChar = char2;
   _global.setTimeout(Delegate.create(this, BramSpeak), 1000);
}
function BramRunning()
{
   panChar = char;
   _root.takeClick._visible = false;
   code.castle.CastleRun.ResumeRunner();
}
function CheckForGarlic()
{
   code.castle.CastleRun.CheckForGarlic2();
}
function ActivateLadderHit()
{
   ladderHit.onEnterFrame = function()
   {
      if(this.hitTest(char))
      {
         delete ladderHit.onEnterFrame;
         ladder.play();
         lPlat1.id = null;
         lPlat2.id = null;
         lPlat3.id = null;
         _root.takeClick._visible = true;
         char.clickClipTarget(charPoint);
         garlicEmitter.StopEmitting();
      }
   };
}
function placeFunction()
{
   syringe._visible = false;
}
function BatSequence()
{
   _root.takeClick._visible = true;
   panChar = char2;
   code.castle.CastleRun.PauseChaser();
}
function BramIntoBat() /*: 6 */
{
   _root.manualSay(char2, "You won't escape me that easily!");
   char2.sayFunction = function() /*: 5 */
   {
      delete char2.sayFunction;
      sharedContent.startLightning();
      bat._x = char2._x - 20;
      bat._y = char2._y - 50;
      char2._visible = false;
      bat._visible = true;
      panChar = bat;
      bat.init();
      com.greensock.TweenLite.to(bat, 3, {_x: batPoint._x, _y: batPoint._y, ease: com.greensock.easing.Cubic.easeInOut, onComplete: SyringeSequence});
   };
}
function SyringeSequence()
{
   _root.navBar.btnInventory._visible = false;
   _root.navBar.btnWardrobe._visible = false;
   panChar = char;
   _root.takeClick._visible = false;
   char1._xscale = 100;
   char._xscale = 100;
   _root.manualSay(char1, "Quick!\nThe Syringe!");
   char.avatar.itemFrame = "VCcrossbow";
   equipSyringe = true;
   char.avatar.setParts();
   block._visible = true;
   _root.pointer.gotoAndStop("target");
   batOrigX = bat._x;
   batOrigY = bat._y;
   MoveBat();
}
function MoveBat() /*: 6 */
{
   function moveMe() /*: 6 */
   {
      var _loc1_ = Math.random() * 6.283185307179586;
      r = Math.sqrt(Math.random());
      x = 170 * r * Math.cos(_loc1_);
      y = 170 * r * Math.sin(_loc1_);
      com.greensock.TweenLite.to(bat, 1, {_x: batOrigX + x, _y: batOrigY + y, ease: com.greensock.easing.Cubic.easeInOut, onComplete: moveMe});
   }
   function moveAgain()
   {
   }
   moveMe();
}
function MissedCount() /*: 4 */
{
   if(missedCount == false)
   {
      missedCount = true;
      darkFade._visible = true;
      com.greensock.TweenLite.to(darkFade, 0.7, {_alpha: 100, onComplete: ReloadScene, onCompleteParams: ["You have missed the count!"]});
   }
}
function FinalSequence()
{
   com.greensock.TweenLite.killTweensOf(bat);
   _root.takeClick._visible = true;
   block._visible = false;
   shotBram = true;
   bat.StickSyringe();
   bat.body.gotoAndStop("panick");
   bat.panick = true;
   panChar = bat;
   sharedContent.startLightning();
   _global.setTimeout(Delegate.create(this, BatCrash), 1000);
}
function BatCrash() /*: 5 */
{
   function Crash() /*: 4 */
   {
      function Fall() /*: 3 */
      {
         char.clickClipTarget(fallPoint);
         com.greensock.TweenLite.to(darkFade, 2, {_alpha: 100, onComplete: EndScene});
      }
      char.action("hurt");
      com.greensock.TweenLite.to(char, 0.5, {_x: char._x + 400, onComplete: Fall});
      darkFade._visible = true;
      bat.onEnterFrame = function()
      {
         this._x = char._x - 5;
         this._y = char._y - 50;
      };
   }
   com.greensock.TweenLite.to(bat, 1, {_x: char._x - 5, _y: char._y - 50, ease: com.greensock.easing.Cubic.easeIn, onComplete: Crash});
   ePlat1.id = null;
   ePlat2.id = null;
   ePlat3.id = null;
   ePlat4.id = null;
   ePlat5.id = null;
   ePlat6.id = null;
   ePlat7.id = null;
   ePlat8.id = null;
   ePlat9.id = null;
   ePlat10.id = null;
}
function FailScene() /*: 4 */
{
   panChar = char1;
   darkFade._visible = true;
   com.greensock.TweenLite.to(darkFade, 1.5, {_alpha: 100, onComplete: ReloadScene, onCompleteParams: ["Bram has claimed his latest victim!"]});
}
function EndScene()
{
   _root.char.avatar.completeEvent("vampire_shotCount");
   char.loadScene("GreatHall", 1148, -35, _root.island);
}
function breakWindow()
{
   createShards(1295, 1988, 200, 200, 40);
}
function createShards(xCenter, yCenter, xSpan, ySpan, numShards) /*: 6 4 2 1 3 5 */
{
   for(i = 1; i <= numShards; i++)
   {
      shard = bg.attachMovie("GlassShard", "shard" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
      shard.gotoAndStop(Math.ceil(Math.random() * shard._totalframes));
      shard._xscale = shard._yscale = Math.random() * 50 + 50;
      shard._rotation = Math.random() * 360;
      shard._x = xCenter + Math.random() * xSpan - xSpan / 2;
      shard._y = yCenter + Math.random() * ySpan - ySpan / 2;
      shard.vx = (shard._x - xCenter) / 20;
      shard.vy = (shard._y - yCenter) / 20 - 3;
      shard.onEnterFrame = moveShard;
   }
}
function moveShard()
{
   this.vy += 0.5;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx * 5;
   if(this._y > -_root.camera._y + 500)
   {
      this.removeMovieClip();
   }
}
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
baseGround = 4000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "CastleTowers";
roomNo = 614;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
var usedGarlic = false;
var equipSyringe = false;
var shotBram = false;
var batOrigX;
var batOrigY;
var missedCount = false;
