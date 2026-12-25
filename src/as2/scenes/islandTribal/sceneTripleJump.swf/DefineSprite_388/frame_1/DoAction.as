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
   heatTXT._x = 327;
   heatTXT._y = 625;
}
function init2()
{
   sharedContent.poptropolis.showInstructions("triplejump");
}
function startMatch()
{
   _root.pointer.gotoAndStop("target");
   savedCharEOF = char.onEnterFrame;
   _global.setTimeout(Delegate.create(this, ShowHeatText), 300);
   delete bg.onPress;
   delete bg.onRollOver;
   delete char.onRollOver;
   delete char.onPress;
   delete char.onMouseDown;
   delete char.onMouseUp;
   delete char.onEnterFrame;
   char.mouseFollow = false;
   char.airControl = false;
   this.onPress = function()
   {
      delete char.onEnterFrame;
      mouseDown = true;
      char.avatar.gotoAndPlay("longjumpstart");
   };
   this.onRelease = function()
   {
      mouseDown = false;
      if(runSpeed > 0)
      {
         char.avatar.gotoAndPlay("longjumplaunch");
         vSpeed = -12;
         checkForLanding = true;
         delete this.onPress;
         delete this.onRelease;
         onGround = false;
      }
      else
      {
         char.onEnterFrame = savedCharEOF;
         char.charState = null;
      }
   };
}
function StartRun()
{
   char.charState = "run";
   runSpeed = 8;
   this.onEnterFrame = Tick;
}
function Tick() /*: 9 */
{
   delete bg.onPress;
   if(mouseDown == true)
   {
      if(fouled == false)
      {
         if(OverMC() == runway && OverMC() != null)
         {
            if(runSpeed < runSpeedMAX)
            {
               runSpeed += 0.5;
               char.speed += 0.25;
            }
         }
         else
         {
            fouled = true;
            char.onEnterFrame = savedCharEOF;
            char.charState = null;
            delete this.onEnterFrame;
            delete this.onPress;
            delete this.onRelease;
            this.onEnterFrame = function()
            {
               char._x += runSpeed;
               _root.trc(char._y);
               if(char._y >= 1100)
               {
                  fouled = true;
                  _global.setTimeout(Delegate.create(this, ReportScore), 1500);
                  delete this.onEnterFrame;
               }
            };
         }
         char.dust();
      }
   }
   if(onGround == true)
   {
      if(fouled == false && OverMC() == null)
      {
         fouled = true;
         char.onEnterFrame = savedCharEOF;
         char.charState = null;
         delete this.onEnterFrame;
         delete this.onPress;
         delete this.onRelease;
         this.onEnterFrame = function()
         {
            char._x += runSpeed;
            _root.trc(char._y);
            if(char._y >= 1100)
            {
               fouled = true;
               _global.setTimeout(Delegate.create(this, ReportScore), 1500);
               delete this.onEnterFrame;
            }
         };
      }
   }
   if(checkForLanding == true || fouled == true)
   {
      char._y += vSpeed;
      if(vSpeed < vSpeedMIN)
      {
         vSpeed += 0.8;
      }
      if(char._y > 1100)
      {
         fouled = true;
         _global.setTimeout(Delegate.create(this, ReportScore), 1500);
      }
   }
   if(OverMC() != null)
   {
      groundLevel = 780;
   }
   else
   {
      groundLevel = 1300;
   }
   if(char._y >= groundLevel - 100 && checkForLanding == true && vSpeed > 0 && fouled == false)
   {
      char.avatar.gotoAndPlay("longjumpland");
   }
   if(char._y < groundLevel || checkForLanding != true)
   {
      char._x += runSpeed;
   }
   else
   {
      onGround = true;
      if(landingNum < 2)
      {
         checkForLanding = false;
         runSpeed += 2;
         if(landingNum == 1)
         {
            this.onPress = function()
            {
               if(onGround == true)
               {
                  char.avatar.gotoAndPlay("longjumplaunch");
                  vSpeed = jumpSpeed;
                  runSpeed += 2;
                  _root.trc("Final Jump: " + jumpSpeed);
                  checkForLanding = true;
                  delete this.onPress;
                  onGround = false;
               }
            };
         }
         else
         {
            this.onPress = function()
            {
               if(onGround == true)
               {
                  char.avatar.gotoAndPlay("longjumplaunch");
                  vSpeed = -12;
                  checkForLanding = true;
                  delete this.onPress;
                  if(OverMC()._name == "land1" || OverMC()._name == "land2")
                  {
                     CalcLanding(OverMC());
                  }
                  onGround = false;
               }
            };
         }
         landingNum++;
      }
      else
      {
         runSpeed = 0;
         delete this.onEnterFrame;
         char.avatar.gotoAndPlay("skid");
         com.greensock.TweenLite.to(char, 0.5, {_x: char._x + vSpeed * 4, onComplete: Normalize, onCompleteParams: [this], onUpdate: CreateDust, onUpdateParams: [this]});
         vSpeed = 0;
         score = Math.round((char._x - landMarker._x) / 14.5 * 10) / 10 + 30;
         _root.trc("___________TRIPLE JUMP DISTANCE: " + score);
      }
   }
}
function Normalize($displayObject)
{
   _root.trc("Normalizing!");
   $displayObject.char.speed = 0;
   $displayObject.char.vSpeed = 0;
   $displayObject.char.charState = null;
   $displayObject.char.onEnterFrame = $displayObject.savedCharEOF;
   $displayObject.char.action("proud");
   _global.setTimeout(Delegate.create(this, ReportScore), 2000);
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
function CreateDust($displayObject)
{
   $displayObject.char.dust();
}
function OverMC()
{
   if(char._x >= runway._x && char._x < runway._x + runway._width)
   {
      return runway;
   }
   if(char._x >= land1._x && char._x < land1._x + land1._width)
   {
      return land1;
   }
   if(char._x >= land2._x && char._x < land2._x + land2._width)
   {
      return land2;
   }
   if(char._x >= finallanding._x && char._x < finallanding._x + finallanding._width)
   {
      return finallanding;
   }
   return null;
}
function CalcLanding($landing)
{
   var _loc1_ = (char._x - $landing._x) / $landing._width * 100;
   jumpSpeed = -17 - _loc1_ * 0.085 - Math.random() * 3;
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
      eventTXT.farthestTXT.text = "Your farthest distance: " + $bestScore + " Meters";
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
function ShowHeatText($attempt) /*: 6 0 */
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
   var _loc2_ = new com.greensock.TimelineLite();
   _loc2_.append(new com.greensock.TweenLite(heatTXT, 0.3, {_xscale: 100, _yscale: 100}));
   _loc2_.append(new com.greensock.TweenLite(heatTXT, 2.5, {_xscale: 100, _yscale: 100}));
   _loc2_.append(new com.greensock.TweenLite(heatTXT, 0.3, {_xscale: 40, _yscale: 40, _alpha: 0}));
}
function ReloadScene($reason)
{
   char.loadScene(_root.desc, 126, 779, _root.island);
}
function Reset()
{
   if(events < 3)
   {
      eventTXT._visible = false;
      score = 0;
      mouseDown = false;
      checkForLanding = false;
      runSpeed = 0;
      runSpeedMAX = 20;
      vSpeedMAX = -20;
      vSpeedMIN = 20;
      vSpeed = 0;
      jumpSpeed = -10;
      landing = false;
      fouled = false;
      landed = false;
      landingNum = 0;
      onGround = true;
      landing1reached = false;
      landing2reached = false;
      char._x = 126;
      char._y = 780;
      char.onEnterFrame = savedCharEOF;
      if(!_root.camera.scene.sharedContent.poptropolis.isPractice)
      {
         startMatch();
      }
      else
      {
         sharedContent.poptropolis.showInstructions("triplejump");
      }
   }
   else
   {
      sharedContent.poptropolis.reportScore("triplejump", highScore);
   }
}
jerseyNum = 440;
medalNum = 1027;
loadSharedContent();
baseGround = 1100;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "TripleJump";
roomNo = 649;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var savedCharEOF;
var mouseDown = false;
var checkForLanding = false;
var runSpeed = 0;
var runSpeedMAX = 19;
var vSpeedMAX = -20;
var vSpeedMIN = 20;
var vSpeed = 0;
var jumpSpeed = -10;
var groundLevel;
var landing = false;
var landingNum = 0;
var onGround = true;
var landing1reached = false;
var landing2reached = false;
var fouled = false;
var landed = false;
var score = 0;
var highScore = 0;
var events = 0;
