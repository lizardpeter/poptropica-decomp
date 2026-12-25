function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTribal/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadTribalChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char._xscale = -100;
   sharedContent.loadPoptropolis();
}
function init()
{
   eventTXT._visible = false;
   heatTXT._visible = false;
   pole._visible = false;
}
function init2()
{
   savedCharEOF = char.onEnterFrame;
   savedRot = char.avatar._rotation;
   char.avatar.gotoAndStop("polevaultstart");
   char.avatar.item._visible = false;
   sharedContent.poptropolis.showInstructions("polevault");
   delete bg.onPress;
   delete bg.onRollOver;
   delete char.onRollOver;
   delete char.onPress;
   delete char.onMouseDown;
   delete char.onMouseUp;
   char.mouseFollow = false;
   char.airControl = false;
   releaseMeter._y = char._y;
   releaseMeter._visible = false;
}
function startMatch()
{
   _root.pointer.gotoAndStop("target");
   _global.setTimeout(Delegate.create(this, ShowHeatText), 300);
   releaseMeter._visible = false;
}
function StartRun()
{
   delete char.onEnterFrame;
   delete bg.onPress;
   delete bg.onRollOver;
   delete char.onRollOver;
   delete char.onPress;
   delete char.onMouseDown;
   delete char.onMouseUp;
   char.mouseFollow = false;
   char.airControl = false;
   panChar = camTarg;
   char.avatar.gotoAndStop("polevaultstart");
   char.avatar.item._visible = false;
   char.charState = "run";
   releaseMeter.gotoAndStop(1);
   char.avatar.gotoAndPlay("polevaultstart");
   this.onEnterFrame = Tick;
   this.onPress = function()
   {
      releaseMeter._visible = true;
      pole._visible = true;
      pole._x = char._x;
      pole._y = char._y;
      char.avatar.pole._visible = false;
      pole.play();
      releaseMeter.play();
      this.onRelease = function()
      {
         releaseMeter.stop();
         if(planted == true)
         {
            char.avatar.gotoAndPlay("polevaultlanding");
            vaulted = true;
            vSpeed += vSpeedBoost;
            delete this.onPress;
            delete this.onRelease;
         }
         else
         {
            FalseStart();
         }
      };
   };
}
function Plant()
{
   char.avatar.gotoAndPlay("polevaultlaunch");
   planted = true;
}
function FalseStart()
{
   pole.gotoAndPlay("falseStart");
   Foul();
}
function Foul()
{
   delete this.onEnterFrame;
   char.charState = null;
   char.onEnterFrame = savedCharEOF;
   char.avatar.item._visible = false;
   fouled = true;
   char.action("skid");
   delete this.onPress;
   delete this.onRelease;
   _global.setTimeout(Delegate.create(this, ReportScore), 2000);
}
function Tick()
{
   if(vaulted == false)
   {
      pole._x = char._x;
   }
   else if(char._x + fwdDistance > char._x)
   {
      fwdDistance -= 10;
   }
   camTarg._x = char._x + fwdDistance;
   camTarg._y = char._y;
   if(vaulted == false)
   {
      releaseMeter._x = char._x + 100;
   }
   if(barHit.hitTest(char.avatar.hit) && barFoul == false)
   {
      barFoul = true;
      bar.play();
      runSpeed = 5;
      vSpeed = 2;
      char.action("hurt");
   }
   if(limitHit.hitTest(char) && planted == false)
   {
      pole._visible = true;
      pole._x = char._x;
      pole._y = char._y;
      char.avatar.pole._visible = false;
      FalseStart();
   }
   if(planted == false)
   {
      if(runSpeed < runSpeedMAX)
      {
         runSpeed += 0.5;
         char.speed += 0.5;
      }
      char.dust();
   }
   else
   {
      if(vaulted == false)
      {
         if(runSpeed > 10)
         {
            runSpeed -= 2;
         }
         if(vSpeed > vSpeedMAX)
         {
            vSpeed--;
         }
         pole._x = char._x;
         vSpeedBoost -= 0.45;
      }
      else
      {
         char.vSpeed = vSpeed;
         vSpeed += 0.5;
         if(baseGround - char._y > highestHeight)
         {
            highestHeight = baseGround - char._y;
         }
      }
      char.avatar._rotation += 7;
   }
   if(vaulted == true && char._y >= 1100)
   {
      _root.trc("LANDED!");
      delete this.onEnterFrame;
      char.charState = null;
      char.onEnterFrame = savedCharEOF;
      char.avatar.item._visible = false;
      if(barFoul == false && char._x > 2750)
      {
         char.action("proud");
         score = Math.round(highestHeight / 15 * 10) / 10;
      }
      else
      {
         char.action("grief");
         fouled = true;
         score = 0;
      }
      _global.setTimeout(Delegate.create(this, ReportScore), 2000);
   }
   else
   {
      char._y += vSpeed;
      char._x += runSpeed;
   }
}
function ReportScore()
{
   if(score < 0)
   {
      score = 0;
   }
   if(!_root.camera.scene.sharedContent.poptropolis.isPractice)
   {
      events++;
   }
   if(score > highScore && !_root.camera.scene.sharedContent.poptropolis.isPractice)
   {
      highScore = score;
   }
   ShowEventText(score, events, highScore);
}
function ShowEventText($score, $attempt, $bestScore) /*: 10 9 8 6 */
{
   if(fouled == false)
   {
      eventTXT.largeTXT.text = $score + " Meters!";
   }
   else
   {
      eventTXT.largeTXT.text = "Fouled!";
   }
   switch($attempt)
   {
      case 0:
         eventTXT.attemptTXT.text = "Practice attempt:";
         break;
      case 1:
         eventTXT.attemptTXT.text = "First attempt:";
         break;
      case 2:
         eventTXT.attemptTXT.text = "Second attempt:";
         break;
      case 3:
         eventTXT.attemptTXT.text = "Final attempt:";
         break;
   }
   if($bestScore > 0)
   {
      eventTXT.farthestTXT.text = "Your highest: " + $bestScore + " Meters";
   }
   else
   {
      eventTXT.farthestTXT.text = "";
   }
   eventTXT._x = -_root.camera._x + 320;
   eventTXT._y = -_root.camera._y + 210;
   eventTXT._visible = true;
   eventTXT._xscale = 40;
   eventTXT._yscale = 40;
   eventTXT._alpha = 100;
   var _loc2_ = new com.greensock.TimelineLite({onComplete: Reset});
   _loc2_.append(new com.greensock.TweenLite(eventTXT, 0.3, {_xscale: 100, _yscale: 100}));
   _loc2_.append(new com.greensock.TweenLite(eventTXT, 3, {_xscale: 100, _yscale: 100}));
   _loc2_.append(new com.greensock.TweenLite(eventTXT, 0.3, {_xscale: 40, _yscale: 40, _alpha: 0}));
}
function ShowHeatText($attempt) /*: 5 0 */
{
   if(!_root.camera.scene.sharedContent.poptropolis.isPractice)
   {
      switch(events)
      {
         case 0:
            heatTXT.attemptTXT.text = "First attempt";
            break;
         case 1:
            heatTXT.attemptTXT.text = "Second attempt";
            break;
         case 2:
            heatTXT.attemptTXT.text = "Final attempt";
            break;
      }
   }
   else
   {
      heatTXT.attemptTXT.text = "Practice attempt";
   }
   heatTXT._visible = true;
   heatTXT._xscale = 40;
   heatTXT._yscale = 40;
   heatTXT._alpha = 100;
   heatTXT.play();
   var _loc2_ = new com.greensock.TimelineLite();
   _loc2_.append(new com.greensock.TweenLite(heatTXT, 0.3, {_xscale: 100, _yscale: 100}));
}
function Reset()
{
   if(events < 3)
   {
      eventTXT._visible = false;
      score = 0;
      highestHeight = 0;
      fwdDistance = 180;
      mouseDown = false;
      checkForLanding = false;
      runSpeed = 0;
      runSpeedMAX = 20;
      vSpeedMAX = -20;
      vSpeedMIN = 20;
      vSpeed = 0;
      vSpeedBoost = 0;
      jumpSpeed = -10;
      landing = false;
      fouled = false;
      landed = false;
      planted = false;
      vaulted = false;
      barFoul = false;
      pole._visible = false;
      pole.gotoAndStop(1);
      bar.gotoAndStop(1);
      releaseMeter._visible = false;
      releaseMeter.gotoAndStop(1);
      delete char.onEnterFrame;
      char.onEnterFrame = null;
      char._x = 134;
      char._y = 1150;
      char.avatar._rotation = savedRot;
      char.avatar.item._visible = false;
      char.avatar.gotoAndStop("polevaultstart");
      camTarg._x = 315.05;
      camTarg._y = 1092.25;
      panChar = camTarg;
      if(!_root.camera.scene.sharedContent.poptropolis.isPractice)
      {
         startMatch();
      }
      else
      {
         sharedContent.poptropolis.showInstructions("polevault");
      }
   }
   else
   {
      sharedContent.poptropolis.reportScore("polevault", highScore);
   }
}
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
baseGround = 1150;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "PoleVault";
roomNo = 647;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var savedCharEOF;
var runSpeed = 8;
var runSpeedMAX = 18;
var vSpeedMAX = -20;
var vSpeedMIN = 20;
var vSpeed = 0;
var vSpeedBoost = 0;
var planted = false;
var vaulted = false;
var barFoul = false;
var fouled = false;
var fwdDistance = 180;
var highestHeight = 0;
var score = 0;
var highScore = 0;
var savedRot;
var events = 0;
