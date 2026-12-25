function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 5987163, "squint", "astroGuard1", "magician", "nateG", "MTeiffel", "SS", "SS", 1, 1, "labCoat", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char.avatar.completeEvent("gameshow_foundInventor");
   setBitmaps();
   setPhonograph();
   setDoor();
   char._x = 163;
   char._y = 500;
   _root.camera._x = 0;
}
function init2()
{
   startVentLook();
}
function setBitmaps()
{
   _root.convertToBitmap(fogMachine.vectorArt, false);
   _root.convertToBitmap(phonograph.vectorArt, false);
   _root.convertToBitmap(elevator.vectorArt, false);
   _root.convertToBitmap(ball.vectorArt, true);
   _root.convertToBitmap(ladder.vectorArt, true);
   _root.convertToBitmap(floorChunk.vectorArt, true);
   _root.convertToBitmap(door, true);
}
function startVentLook()
{
   _root.takeClick._visible = true;
   char._xscale = -char.charScale;
   fogWall.id = null;
   char1._visible = false;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         delete onEnterFrame;
         _root.manualSay(char, "I guess that explains why\nthe AC isn't working.");
         char.sayFunction = function()
         {
            delete this.sayFunction;
            showInventor();
         };
      }
      else if(wait == 15)
      {
         panChar = ventPan;
      }
   };
}
function showInventor()
{
   char1._visible = true;
   char1.action("place");
   onEnterFrame = function()
   {
      if(char1._y > ventHit._y + 0.1)
      {
         char1.dy = (ventHit._y - char1._y) / 3;
         if(char1.dy < -10)
         {
            char1.dy = -10;
         }
         char1._y = char1.ground = char1.targetY += char1.dy;
      }
      else
      {
         delete onEnterFrame;
         _root.manualSay(char1, "How did you\nget in here!?");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "I'm here to help.");
            char.sayFunction = function()
            {
               delete this.sayFunction;
               _root.manualSay(char1, "I don't believe you.\nYou're just one of Holmes's\nhenchmen in a human disguise.");
               char1.sayFunction = function()
               {
                  delete this.sayFunction;
                  startChase();
               };
            };
         };
      }
   };
}
function startChase()
{
   char1.checkHits = true;
   panChar = char1;
   char1.clickClipTarget(chase1);
   char1.reachedTargetFunction = function()
   {
      delete char1.reachedTargetFunction;
      char1.canRun = true;
      char1.clickClipTarget(chase2);
   };
   onEnterFrame = function()
   {
      if(char1._x > fogWall._x)
      {
         panChar = fogMachine;
         onEnterFrame = checkPhonograph;
         dropFogMachine();
      }
   };
}
function dropFogMachine()
{
   fogMachine.vy = 0;
   fogMachine.onEnterFrame = function()
   {
      this.vy += 0.8;
      this._y += this.vy;
      if(this._y >= baseGround)
      {
         dustExplosion(this._x, baseGround, 150);
         this._y = baseGround;
         delete this.onEnterFrame;
         delete char1.onEnterFrame;
         char1._x = chase2._x;
         char1._y = chase2._y;
         char1._xscale = 100;
         char1.avatar.gotoAndPlay("stand");
         shakeScene();
         endShakeFunction = function()
         {
            delete endShakeFunction;
            fogWall.id = "hit";
            panChar = char;
            _root.takeClick._visible = false;
         };
      }
   };
   plank1.vy = 0;
   plank2.vy = 0;
   plank1.vr = 2;
   plank2.vr = -2.5;
   plank1.onEnterFrame = plank2.onEnterFrame = function()
   {
      this.vy += 1;
      this._y += this.vy;
      this._rotation += this.vr;
      if(this._y > downLimit)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
}
function shakeScene()
{
   if(sceneShaker == undefined)
   {
      createEmptyMovieClip("sceneShaker", getNextHighestDepth());
   }
   sceneShaker.mag = 6;
   sceneShaker.t = 0;
   sceneShaker.onEnterFrame = function()
   {
      this.t += 1.5707963267948966;
      _y = this.mag * Math.sin(this.t);
      this.mag -= 0.2;
      if(this.mag <= 0)
      {
         delete this.onEnterFrame;
         _y = 0;
         endShakeFunction();
      }
   };
}
function checkPhonograph()
{
   if(phonograph._x < 938)
   {
      phonograph._x = 938;
   }
   else if(phonograph._x > 1250)
   {
      char.mouseFollow = false;
      char.airControl = false;
      char.speed = 0;
      char.vSpeed = 0;
      char.charState = null;
      onEnterFrame = checkLadder;
      delete phonograph.onEnterFrame;
      dropElevator();
   }
}
function dropElevator()
{
   _root.takeClick._visible = true;
   panChar = elevator;
   elevator.vy = 0;
   elevator.onEnterFrame = function()
   {
      this.vy += 1;
      this._y += this.vy;
      phonograph._y += this.vy;
      phonograph._x += (this._x - phonograph._x) / 8;
      if(this._y >= 772)
      {
         dustExplosion(this._x, 800, 120);
         delete this.onEnterFrame;
         this._y = phonograph._y = 772;
         shakeScene();
         endShakeFunction = function()
         {
            delete endShakeFunction;
            elevatorHit.id = null;
            panChar = char;
            _root.takeClick._visible = false;
         };
      }
   };
}
function checkLadder()
{
   if(char._x > ladderHit._x - 70)
   {
      delete this.onEnterFrame;
      _root.takeClick._visible = true;
      char.clickClipTarget(ladderHit);
      char.mouseFollow = false;
      ladderHit.targetFunction = function()
      {
         pushBall();
      };
   }
}
function pushBall()
{
   panChar = ball;
   char1.action("push");
   ball.vx = -1;
   ball.onEnterFrame = function()
   {
      this._x += this.vx;
      this._rotation += this.vx;
      char1._x += this.vx;
      if(this._x < 1605)
      {
         char1.action("laugh");
         this.vy = 0;
         this.onEnterFrame = function()
         {
            this.vy += 1;
            this._x += this.vx;
            this._y += this.vy;
            this._rotation += this.vx;
            if(!this.bounced && this._y > 500)
            {
               this.bounced = true;
               this._y = 500;
               this.vy = -3;
               dropLadder();
               _root.showSound("crunch", this._x, this._y, 2);
            }
            if(this._y > downLimit + 100)
            {
               delete this.onEnterFrame;
               this._visible = false;
            }
         };
      }
   };
}
function dropLadder()
{
   char.airControl = false;
   panChar = char;
   ladder.vr = 1;
   floorChunk.vr = -1;
   floorChunk.vy = 0;
   floorChunk.onEnterFrame = function()
   {
      this.vy += 1.5;
      ladder._y += this.vy;
      this._y += this.vy;
      ladderHit._y += this.vy;
      ladder._rotation += ladder.vr;
      this._rotation += this.vr;
      if(!fellThroughFloor && char._y >= baseGround)
      {
         fellThroughFloor = true;
         dustExplosion(char._x, baseGround, 50);
         _root.takeClick._visible = false;
      }
      if(ladder._y > downLimit)
      {
         delete this.onEnterFrame;
         this._visible = false;
         ladder._visible = false;
         ladderHit.id = null;
         char1._visible = false;
         panelKeypad._visible = true;
         panelKeypad.isHot = true;
      }
   };
}
function setDoor()
{
   panelKeypad._visible = false;
   doorExit.targetFunction = function()
   {
      _root.manualSay(char, "He must have escaped through\nthis door, but it's locked!");
   };
   panelHit.onRollOver = _root.useArrow;
   panelHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   panelHit.targetFunction = function()
   {
      char._xscale = -char.charScale;
      _root.manualSay(char, "I don't know the combination.\nI wonder if his body heat is\nstill on the buttons...");
   };
}
function useHeatVision()
{
   if(char._x > doorArea._x && char._y < doorArea._y)
   {
      char.clickClipTarget(panelHit);
      panelHit.targetFunction = function()
      {
         _root.hideSay(char);
         char._xscale = -char.charScale;
         _root.popup("GameShow/securityPanel.swf", true, true);
      };
   }
   else
   {
      sharedContent.startHeatVision();
   }
}
function openDoor()
{
   _root.takeClick._visible = true;
   char.avatar.completeEvent("gameshow_chasedInventor");
   door.setMask(doorMask);
   door.onEnterFrame = function()
   {
      this._x -= 2;
      if(this._x < 1550)
      {
         delete this.onEnterFrame;
         this._visible = false;
         char.clickClipTarget(doorExit);
      }
   };
   doorExit.targetFunction = function()
   {
      char.exitRoom(this);
   };
}
function dustExplosion(px, py, spread) /*: 4 3 2 1 */
{
   for(i = 1; i <= 200; i++)
   {
      makeMote(px + Math.random() * spread - spread / 2, py, Math.random() * 20 - 10, Math.random() * 20 - 10);
   }
}
function makeMote(moteX, moteY, moteVX, moteVY) /*: 5 2 1 4 3 */
{
   mote = bg.createEmptyMovieClip("mote" + bg.getNextHighestDepth(), bg.getNextHighestDepth());
   mote.attachBitmap(moteBitmap, 1);
   mote._x = moteX;
   mote._y = moteY;
   mote._alpha = 50;
   mote.vx = moteVX;
   mote.vy = moteVY;
   mote.onEnterFrame = moveMote;
}
function moveMote()
{
   this.vy += 0.2;
   this.vx *= 0.9;
   this.vy *= 0.9;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 0.5;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
baseGround = 798;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Storage Room Chase";
roomNo = 513;
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
var moteBitmap = new flash.display.BitmapData(2, 2, false, 4294967295.0);
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
