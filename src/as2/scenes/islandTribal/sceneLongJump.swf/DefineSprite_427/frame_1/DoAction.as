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
   heatTXT._x = 380;
   heatTXT._y = 716;
}
function init2()
{
   sharedContent.poptropolis.showInstructions("longjump");
}
function startMatch()
{
   _root.pointer.gotoAndStop("target");
   if(char.onEnterFrame)
   {
      savedCharEOF = char.onEnterFrame;
   }
   _global.setTimeout(Delegate.create(this, ShowHeatText), 300);
   delete bg.onPress;
   delete bg.onRollOver;
   delete char.onRollOver;
   delete char.onPress;
   delete char.onMouseDown;
   delete char.onMouseUp;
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
         _root.trc(jumpSpeed);
         vSpeed = jumpSpeed;
         checkForLanding = true;
         delete this.onRelease;
         this.onPress = function()
         {
            char.avatar.gotoAndPlay("longjumpswing");
            runSpeed += 5;
            if(vSpeed >= 0)
            {
               vSpeed -= 5;
            }
            delete this.onPress;
         };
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
function Tick()
{
   delete bg.onPress;
   if(mouseDown == true)
   {
      if(fouled == false)
      {
         if(char._x < mudArea._x)
         {
            if(runSpeed < runSpeedMAX)
            {
               runSpeed += 0.25;
               char.speed += 0.25;
            }
         }
         else
         {
            fouled = true;
            char.avatar.gotoAndPlay("longjumpland");
            delete this.onRelease;
         }
      }
      char.dust();
   }
   if(checkForLanding == true || fouled == true)
   {
      if(landed == false)
      {
         char._y += vSpeed;
         if(vSpeed < vSpeedMIN)
         {
            vSpeed += 0.5;
         }
      }
   }
   if(char._x >= jumpArea._x && char._x < jumpArea._x + jumpArea._width)
   {
      _loc2_ = (char._x - jumpArea._x) / jumpArea._width * 100;
      jumpSpeed = -10 - _loc2_ * 0.075 - (Math.random() * 4 - 2);
   }
   if(char._x >= mudArea._x && char._x < mudArea._x + mudArea._width)
   {
      groundLevel = baseGround;
   }
   else
   {
      groundLevel = 930;
   }
   if(char._y >= groundLevel - 120 && checkForLanding == true && vSpeed > 0 && landing == false)
   {
      char.avatar.gotoAndPlay("longjumpland");
      landing = true;
   }
   if(char._y < groundLevel || checkForLanding != true)
   {
      if(fouled == false)
      {
         char._x += runSpeed;
      }
      else
      {
         Land();
      }
   }
   else
   {
      Land();
   }
}
function Land() /*: 10 */
{
   function Normalize($displayObject)
   {
      $displayObject.char.jumping = false;
      $displayObject.char.speed = 0;
      $displayObject.char.vSpeed = 0;
      $displayObject.char.charState = null;
      $displayObject.char.onEnterFrame = $displayObject.savedCharEOF;
      if($displayObject.char._x > $displayObject.mudArea._x + $displayObject.mudArea._width)
      {
         $displayObject.char.action("proud");
      }
      else if($displayObject.char._x < $displayObject.mudArea._x)
      {
         $displayObject.char.action("grief");
      }
      else if(fouled == false)
      {
         $displayObject.char.action("stand");
      }
      else
      {
         $displayObject.char.action("grief");
      }
      _global.setTimeout(Delegate.create(this, ReportScore), 1000);
   }
   function CreateDust($displayObject)
   {
      $displayObject.char.dust();
   }
   runSpeed = 0;
   landed = true;
   delete this.onEnterFrame;
   delete this.onPress;
   delete this.onRelease;
   if(char._x >= mudArea._x && char._x < mudArea._x + mudArea._width && fouled == false)
   {
      char._y = char.ground = char.baseGround = 960;
      com.greensock.TweenLite.to(char, 0.5, {_x: char._x + vSpeed, _y: baseGround});
      if(char._x > mudArea._x + mudArea._width - 60)
      {
         mudSplash._x = mudArea._x + mudArea._width - 60;
      }
      else if(char._x < mudArea._x + 40)
      {
         mudSplash._x = mudArea._x + 40;
      }
      else
      {
         mudSplash._x = char._x;
      }
      mudSplash._y = char._y - 30;
      mudSplash.play();
      _global.setTimeout(Delegate.create(this, ReportScore), 1000);
   }
   else if(fouled == false)
   {
      char.avatar.gotoAndPlay("skid");
      com.greensock.TweenLite.to(char, 0.5, {_x: char._x + vSpeed * 4, onComplete: Normalize, onCompleteParams: [this], onUpdate: CreateDust, onUpdateParams: [this]});
   }
   if(fouled == true)
   {
      _root.trc("landed in foul");
      com.greensock.TweenLite.to(char, 0.5, {_x: char._x + 30, _y: baseGround, onComplete: Normalize, onCompleteParams: [this]});
   }
   if(fouled == false)
   {
      score = Math.round((char._x - mudArea._x) / 16.6 * 10) / 10;
   }
   else
   {
      score = 0;
   }
   _root.trc("___________LONG JUMP DISTANCE: " + score);
   vSpeed = 0;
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
      char._x = 378.4;
      char._y = 930;
      char.onEnterFrame = savedCharEOF;
      if(!_root.camera.scene.sharedContent.poptropolis.isPractice)
      {
         startMatch();
      }
      else
      {
         sharedContent.poptropolis.showInstructions("longjump");
      }
   }
   else
   {
      sharedContent.poptropolis.reportScore("longjump", highScore);
   }
}
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
baseGround = 960;
gravity = 0.6;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "LongJump";
roomNo = 646;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
var savedCharEOF;
var mouseDown = false;
var checkForLanding = false;
var runSpeed = 0;
var runSpeedMAX = 20;
var vSpeedMAX = -20;
var vSpeedMIN = 20;
var vSpeed = 0;
var jumpSpeed = -10;
var groundLevel;
var landing = false;
var fouled = false;
var landed = false;
var score = 0;
var highScore = 0;
var events = 0;
