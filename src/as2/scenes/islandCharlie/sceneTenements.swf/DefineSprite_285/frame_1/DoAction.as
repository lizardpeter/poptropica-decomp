function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char1.avatar.nextFrame();
   char1.checkHits = true;
   char1.baseGround = baseGround;
   char1.isMasked = true;
   char1._visible = false;
   char2.createNPC(0, 0, 0, 0, "specific", 1, 1, 15854560, 14865262, "open", "wkcharlie", "bags", 1, "wkcharlie", "wkcharlie", "wkcharlie", 1, 1, "wkcharlie", 1);
   char2.avatar.nextFrame();
   char2._visible = false;
   char2._xscale = -100;
   delete char2.onRollOver;
   delete char2.onPress;
   delete char2.onRelease;
   _root.nextFrame();
}
function init()
{
   char1._xscale = -100;
   coin1.onRollOver = _root.useArrow;
   coin2.onRollOver = _root.useArrow;
   coin3.onRollOver = _root.useArrow;
   coin1.onPress = function()
   {
      char.clickClipTarget(coin1);
   };
   coin2.onPress = function()
   {
      char.clickClipTarget(coin2);
   };
   coin3.onPress = function()
   {
      char.clickClipTarget(coin3);
   };
   coin1.targetFunction = function()
   {
      if(!char.avatar.checkItem(silverCoinNum) && !char.avatar.checkEvent("charlie_foundCoin"))
      {
         _root.pickedItem = silverCoinNum;
         _root.popup("getcard.swf");
         char.avatar.getItem(silverCoinNum);
         char.avatar.completeEvent("charlie_foundCoin");
      }
      else
      {
         _root.manualSay(char, "Empty.");
      }
   };
   coin2.targetFunction = function()
   {
      _root.manualSay(char, "Empty.");
   };
   coin3.targetFunction = function()
   {
      _root.manualSay(char, "Empty.");
   };
   if(char.avatar.checkEvent("charlie_ticketBlewAway") && !char.avatar.checkItem(goldenTicketNum))
   {
      ticketTarg = ticketPoint1;
      ticket.bx = 3528;
      ticket.radius = ticket._x - ticket.bx;
      ticket.vx = 0;
      ticket.vy = 0;
      ticket.t = 0;
      ticket.onEnterFrame = flyTicket;
   }
   else
   {
      ticket._visible = false;
   }
}
function init2()
{
   if(!char.avatar.checkEvent("charlie_sawCharlieAtHouse"))
   {
      charlieHit.onEnterFrame = function()
      {
         if(this.hitTest(char) && char.avatar.checkItem(silverCoinNum))
         {
            delete this.onEnterFrame;
            _root.takeClick._visible = true;
            panChar = char1;
            char.mouseFollow = false;
            char.airControl = false;
            bg.onRelease();
            _global.setTimeout(Delegate.create(this, openDoor), 1000);
         }
      };
   }
   door.onRollOver = _root.useArrow;
   door.onPress = function()
   {
      char.clickClipTarget(charPoint2);
      charPoint2.targetFunction = function()
      {
         char.action("knock");
         door.gotoAndPlay("knock");
         if(doorAnswered == false)
         {
            window.play();
         }
      };
   };
}
function answerDoor()
{
   if(doorAnswered == false)
   {
      _root.manualSay(char2, "It must be that\ndebt collector again.\nPretend that no one is home.");
      doorAnswered = true;
   }
}
function openDoor()
{
   door.play();
}
function activateCharlie()
{
   char1._visible = true;
   char1.fastSpin = 0;
   char1.slowSpin = 0;
   char1.clickClipTarget(charPoint1);
   char1.avatar.mouthFrame = "mtTwain";
   char1.avatar.head.mouth.gotoAndStop("mtTwain");
   char1.avatar.head.eyes.pupils.gotoAndStop("down");
   char1.reachedTargetFunction = function()
   {
      _global.setTimeout(Delegate.create(this, leaveCharlie), 1000);
   };
}
function leaveCharlie()
{
   _root.manualSay(char1, "Cabbage water for\ndinner again...\nYuck!");
   char1.sayFunction = function()
   {
      delete char1.sayFunction;
      char1.avatar.head._rotation = -5;
      char1.maxSpeed = 5;
      char1.targetX = 2900;
      delete char1.onPress;
      delete char1.onRollOver;
      panChar = char;
      _root.takeClick._visible = false;
      char1.avatar.onEnterFrame = function()
      {
         char1.avatar.head.eyes.pupils.gotoAndStop("down");
      };
      char.avatar.completeEvent("charlie_sawCharlieAtHouse");
   };
}
function flyTicket()
{
   if(settle == true)
   {
      this.t += 0.6;
   }
   else
   {
      this.t += 0.2;
   }
   if(distance(this, _root.camera.scene.char) < 200)
   {
      this.ax = (_root.camera.scene.ticketTarg._x - this._x) / 300;
      this.ay = (_root.camera.scene.ticketTarg._y - this._y) / 300;
   }
   else
   {
      this.ax = (_root.camera.scene.ticketTarg._x - this._x) / 700;
      this.ay = (_root.camera.scene.ticketTarg._y - this._y) / 700;
   }
   this.vx += this.ax - 3 * Math.cos(this.t * 0.3);
   this.vy += this.ay - 3 * Math.sin(this.t);
   if(distance(this, _root.camera.scene.char) < 200)
   {
      this.vx *= 1;
      this.vy *= 0.9;
   }
   else
   {
      this.vx *= 0.85;
      this.vy *= 0.85;
   }
   this._x += this.vx;
   this._y += this.vy;
   this.radians = Math.atan2(this.vy, this.vx);
   this._rotation = 180 * this.radians / 3.141592653589793;
   if(distance(this, _root.camera.scene.ticketTarg) < 100)
   {
      _root.camera.scene.reachedTarg = true;
      if(tC == 7)
      {
         settle = true;
      }
   }
   if(_root.camera.scene.reachedTarg && distance(this, _root.camera.scene.char) < 200)
   {
      nextTicketTarg();
   }
}
function nextTicketTarg()
{
   tC++;
   if(this["ticketPoint" + tC] != null)
   {
      reachedTarg = false;
      ticketTarg = this["ticketPoint" + tC];
   }
   else
   {
      if(!char.avatar.checkItem(goldenTicketNum))
      {
         ticket._visible = false;
         _root.pickedItem = goldenTicketNum;
         _root.popup("getcard.swf");
         char.avatar.getItem(goldenTicketNum);
         delete ticket.onEnterFrame;
      }
      savedCharState = char.charState;
      char.charState == "stand";
      char.charState = savedCharState;
   }
}
function distance($targ1, $targ2) /*: 3 2 1 */
{
   return Math.sqrt(($targ1._x - $targ2._x) * ($targ1._x - $targ2._x) + ($targ1._y - $targ2._y) * ($targ1._y - $targ2._y));
}
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
baseGround = 1976;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Tenements";
roomNo = 719;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(2);
var tC = 1;
var ticketTarg;
var reachedTarg = false;
var settle = false;
var doorAnswered = false;
