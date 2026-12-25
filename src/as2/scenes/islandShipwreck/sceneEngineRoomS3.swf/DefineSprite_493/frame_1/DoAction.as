function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 13806194, 5257770, "open", "shark", "SRstubb", 1, "SRstubb", "SRstubb", "MTnyReporter", 1, "maintenanceMan", 1, 1);
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   char1Block._visible = false;
   char1.interaction = "phrase";
   if(char.avatar.checkEvent("shipwreck_freedStubbs"))
   {
      char1._xscale = -100;
      sharedContent.makeWater(1860, water);
      setupFinalConversation();
      steam1._visible = false;
      steam2._visible = false;
      steam3._visible = false;
      steam4._visible = false;
      delete steam1.onEnterFrame;
      delete steam2.onEnterFrame;
      delete steam3.onEnterFrame;
      delete steam4.onEnterFrame;
   }
   else
   {
      setupPipes();
      setupFirstConversation();
      char1.talkyText = "We need to get\nthis steam off.";
      sharedContent.makeWater(1860, water);
   }
   sharedContent.addOxygenBubble(920, 1987);
   sharedContent.addOxygenBubble(385, 1980);
}
function init2()
{
}
function setupFirstConversation()
{
   p1.onEnterFrame = function()
   {
      if(char.currentHit == this)
      {
         char1._xscale = 100;
         _root.takeClick._visible = true;
         panChar = char1;
         char._xscale = -100;
         _root.manualSay(char1, "Be careful, you can't\nget through the steam!");
         char1.sayFunction = function()
         {
            _root.manualSay(char, "What can I do?");
            char.sayFunction = function()
            {
               _root.manualSay(char1, "We need to reduce\nthe pressure!");
               char1.sayFunction = function()
               {
                  _root.manualSay(char1, "After I turn this valve,\nget to the other side and\nturn the other valve before\nthe pressure builds.");
                  char1.sayFunction = function()
                  {
                     beginPipe1();
                     panChar = char;
                     _root.takeClick._visible = false;
                     delete this.sayFunction;
                  };
               };
               delete this.sayFunction;
            };
         };
         delete this.onEnterFrame;
      }
      else if(char1.charState == "stand")
      {
         char1._xscale = -100;
         char1.action("type");
      }
   };
}
function setupPipes()
{
   pipe1.masker._visible = false;
   pipe1.masker.stop();
   pipe2.masker._visible = false;
   pipe2.masker.stop();
   pipe3.masker._visible = false;
   pipe3.masker.stop();
   pipe4.masker._visible = false;
   pipe4.masker.stop();
   bd = new flash.display.BitmapData(1300, 1300, true, 1048575);
   bd2 = new flash.display.BitmapData(1200, 1890, true, 1048575);
   bd3 = new flash.display.BitmapData(800, 1280, true, 1048575);
   bd4 = new flash.display.BitmapData(1200, 800, true, 1048575);
   mc1 = pipe1.masker.createEmptyMovieClip("mc", pipe1.masker.getNextHighestDepth());
   mc1.attachBitmap(bd, this.getNextHighestDepth());
   mc2 = pipe2.masker.createEmptyMovieClip("mc", pipe2.masker.getNextHighestDepth());
   mc2.attachBitmap(bd2, this.getNextHighestDepth());
   mc3 = pipe3.masker.createEmptyMovieClip("mc", pipe3.masker.getNextHighestDepth());
   mc3.attachBitmap(bd3, this.getNextHighestDepth());
   mc4 = pipe4.masker.createEmptyMovieClip("mc", pipe4.masker.getNextHighestDepth());
   mc4.attachBitmap(bd4, this.getNextHighestDepth());
   mc1.cacheAsBitmap = true;
   mc2.cacheAsBitmap = true;
   mc3.cacheAsBitmap = true;
   mc4.cacheAsBitmap = true;
   pipe1.water.setMask(pipe1.masker.mc);
   pipe1.water.cacheAsBitmap = true;
   pipe2.water.setMask(pipe2.masker.mc);
   pipe2.water.cacheAsBitmap = true;
   pipe3.water.setMask(pipe3.masker.mc);
   pipe3.water.cacheAsBitmap = true;
   pipe4.water.setMask(pipe4.masker.mc);
   pipe4.water.cacheAsBitmap = true;
}
function useArrow()
{
   if(!waterFlowing)
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   }
}
function useArrow2()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
}
function spinWheel()
{
   if(this.spinSpeed > 0)
   {
      this._rotation += this.spinSpeed;
      this.spinSpeed -= 0.1;
   }
   else
   {
      delete this.onEnterFrame;
   }
}
function beginPipe1()
{
   if(!waterFlowing)
   {
      pressureOff = false;
      pipe1.masker.play();
      waterFlowing = true;
      mc1.onEnterFrame = function()
      {
         matrix1.tx = pipe1.masker.circle._x;
         matrix1.ty = pipe1.masker.circle._y;
         bd.draw(pipe1.masker.circle, matrix1);
      };
      pipes.pipe1.wheel1.spinSpeed = 6;
      pipes.pipe1.wheel1.onEnterFrame = spinWheel;
      pipes.pipe1.wheel2.onRollOver = useArrow2;
      pipes.pipe1.wheel2.onRelease = completeCircuit;
      delete pipes.pipe1.wheel1.onRelease;
      delete pipes.pipe1.wheel1.onRollOver;
   }
}
function beginPipe2()
{
   if(!waterFlowing)
   {
      pressureOff = false;
      pipe2.masker.play();
      waterFlowing = true;
      mc2.onEnterFrame = function()
      {
         matrix1.tx = pipe2.masker.circle._x;
         matrix1.ty = pipe2.masker.circle._y;
         bd2.draw(pipe2.masker.circle, matrix1);
      };
      pipes.pipe2.wheel1.spinSpeed = 6;
      pipes.pipe2.wheel1.onEnterFrame = spinWheel;
      pipes.pipe2.wheel2.onRollOver = useArrow2;
      pipes.pipe2.wheel2.onRelease = completeCircuit;
      delete pipes.pipe2.wheel1.onRelease;
      delete pipes.pipe2.wheel1.onRollOver;
   }
}
function beginPipe3()
{
   if(!waterFlowing)
   {
      pressureOff = false;
      pipe3.masker.play();
      waterFlowing = true;
      mc3.onEnterFrame = function()
      {
         matrix1.tx = pipe3.masker.circle._x;
         matrix1.ty = pipe3.masker.circle._y;
         bd3.draw(pipe3.masker.circle, matrix1);
      };
      pipes.pipe3.wheel1.spinSpeed = 6;
      pipes.pipe3.wheel1.onEnterFrame = spinWheel;
      pipes.pipe3.wheel2.onRollOver = useArrow2;
      pipes.pipe3.wheel2.onRelease = completeCircuit;
      delete pipes.pipe3.wheel1.onRelease;
      delete pipes.pipe3.wheel1.onRollOver;
   }
}
function beginPipe4()
{
   if(!waterFlowing)
   {
      pressureOff = false;
      pipe4.masker.play();
      waterFlowing = true;
      mc4.onEnterFrame = function()
      {
         matrix1.tx = pipe4.masker.circle._x;
         matrix1.ty = pipe4.masker.circle._y;
         bd4.draw(pipe4.masker.circle, matrix1);
      };
      pipes.pipe4.wheel1.spinSpeed = 6;
      pipes.pipe4.wheel1.onEnterFrame = spinWheel;
      pipes.pipe4.wheel2.onRollOver = useArrow2;
      pipes.pipe4.wheel2.onRelease = completeCircuit;
      delete pipes.pipe4.wheel1.onRelease;
      delete pipes.pipe4.wheel1.onRollOver;
   }
}
function completePipe1()
{
   if(!pressureOff)
   {
      failPipe(pipes.pipe1);
   }
   else
   {
      _root.trc("Pipe 1 completed");
      steam1._visible = false;
      delete steam1.onEnterFrame;
      pipesLeft--;
      waterFlowing = false;
      delete mc1.onEnterFrame;
      panChar = char1;
      var wait = 0;
      char1.action("celebrate");
      _root.takeClick._visible = true;
      this.onEnterFrame = function()
      {
         wait++;
         if(wait > 45)
         {
            _root.manualSay(char1, "You did it!");
            char1.sayFunction = function()
            {
               _root.manualSay(char1, "There are three other\npipes, find them and do\nthe same thing!");
               char1.sayFunction = function()
               {
                  panChar = char;
                  _root.takeClick._visible = false;
               };
            };
            delete this.onEnterFrame;
         }
      };
      pipes.pipe2.wheel1.onRelease = beginPipe2;
      pipes.pipe3.wheel1.onRelease = beginPipe3;
      pipes.pipe4.wheel1.onRelease = beginPipe4;
      pipes.pipe2.wheel1.onRollOver = useArrow;
      pipes.pipe3.wheel1.onRollOver = useArrow;
      pipes.pipe4.wheel1.onRollOver = useArrow;
      pipes.pipe2.wheel2.onRelease = wrongEnd;
      pipes.pipe3.wheel2.onRelease = wrongEnd;
      pipes.pipe4.wheel2.onRelease = wrongEnd;
      pipes.pipe2.wheel2.onRollOver = useArrow;
      pipes.pipe3.wheel2.onRollOver = useArrow;
      pipes.pipe4.wheel2.onRollOver = useArrow;
   }
}
function completePipe2()
{
   if(!pressureOff)
   {
      failPipe(pipes.pipe2);
   }
   else
   {
      _root.trc("Pipe 2 completed");
      steam2._visible = false;
      delete steam2.onEnterFrame;
      delete pipes.pipe2.wheel1.onRollOver;
      delete pipes.pipe2.wheel1.onRelease;
      pipesLeft--;
      waterFlowing = false;
      delete mc2.onEnterFrame;
      panChar = char1;
      var wait = 0;
      char1.action("celebrate");
      _root.takeClick._visible = true;
      this.onEnterFrame = function()
      {
         wait++;
         if(wait > 45)
         {
            if(pipesLeft == 0)
            {
               allPipesOff();
            }
            else
            {
               _root.manualSay(char1, "Excellent! Just " + pipesLeft + " more\nto go!");
               char1.sayFunction = function()
               {
                  panChar = char;
                  _root.takeClick._visible = false;
               };
            }
            delete this.onEnterFrame;
         }
      };
   }
}
function completePipe3()
{
   if(!pressureOff)
   {
      failPipe(pipes.pipe3);
   }
   else
   {
      _root.trc("Pipe 3 completed");
      steam3._visible = false;
      delete steam3.onEnterFrame;
      delete pipes.pipe3.wheel1.onRollOver;
      delete pipes.pipe3.wheel1.onRelease;
      pipesLeft--;
      waterFlowing = false;
      delete mc3.onEnterFrame;
      panChar = char1;
      var wait = 0;
      char1.action("celebrate");
      _root.takeClick._visible = true;
      this.onEnterFrame = function()
      {
         wait++;
         if(wait > 45)
         {
            if(pipesLeft == 0)
            {
               allPipesOff();
            }
            else
            {
               _root.manualSay(char1, "Yes! Just " + pipesLeft + " more\nto go!");
               char1.sayFunction = function()
               {
                  panChar = char;
                  _root.takeClick._visible = false;
               };
            }
            delete this.onEnterFrame;
         }
      };
   }
}
function completePipe4()
{
   if(!pressureOff)
   {
      failPipe(pipes.pipe4);
   }
   else
   {
      _root.trc("Pipe 4 completed");
      steam4._visible = false;
      delete steam4.onEnterFrame;
      delete pipes.pipe4.wheel1.onRollOver;
      delete pipes.pipe4.wheel1.onRelease;
      pipesLeft--;
      waterFlowing = false;
      delete mc4.onEnterFrame;
      panChar = char1;
      var wait = 0;
      char1.action("celebrate");
      _root.takeClick._visible = true;
      this.onEnterFrame = function()
      {
         wait++;
         if(wait > 45)
         {
            if(pipesLeft == 0)
            {
               allPipesOff();
            }
            else
            {
               _root.manualSay(char1, "Perfect! Just " + pipesLeft + "\nmore to go!");
               char1.sayFunction = function()
               {
                  panChar = char;
                  _root.takeClick._visible = false;
               };
            }
            delete this.onEnterFrame;
         }
      };
   }
}
function wrongEnd()
{
   _root.manualSay(char, "I need to turn the\nother end first.");
}
function failPipe(p)
{
   waterFlowing = false;
   delete p.wheel2.onRelease;
   delete p.wheel2.onRollOver;
   p.startX = p._x;
   p.startY = p._y;
   var wait = 0;
   p.onEnterFrame = function()
   {
      wait++;
      if(wait < 120)
      {
         p._x = randRange(p.startX - 3, p.startX + 3);
         p._y = randRange(p.startY - 3, p.startY + 3);
      }
      else
      {
         p._x = p.startX;
         p._y = p.startY;
         p.onEnterFrame = function()
         {
            if(p.water.water._alpha > 0)
            {
               p.water.water._alpha -= 2;
            }
            else
            {
               _root.takeClick._visible = true;
               panChar = char1;
               _root.manualSay(char1, "You need to turn the\nvalve on the other side of\nthe pipe before the pressure\ngets too high!");
               char1.sayFunction = function()
               {
                  switch(p)
                  {
                     case pipes.pipe1:
                        bd.fillRect(bd.rectangle, 0);
                        pipes.pipe1.wheel2.onRollOver = useArrow2;
                        pipes.pipe1.wheel2.onRelease = wrongEnd;
                        beginPipe1();
                        _root.manualSay(char1, "I'll try again. Go\nturn the other valve!");
                        char1.sayFunction = function()
                        {
                           panChar = char;
                           _root.takeClick._visible = false;
                           delete this.sayFunction;
                        };
                        break;
                     case pipes.pipe2:
                        pipes.pipe2.wheel1.onRelease = beginPipe2;
                        pipes.pipe2.wheel1.onRollOver = useArrow;
                        pipes.pipe2.wheel2.onRollOver = useArrow2;
                        pipes.pipe2.wheel2.onRelease = wrongEnd;
                        bd2.fillRect(bd.rectangle, 0);
                        panChar = char;
                        _root.takeClick._visible = false;
                        delete this.sayFunction;
                        break;
                     case pipes.pipe3:
                        pipes.pipe3.wheel1.onRelease = beginPipe3;
                        pipes.pipe3.wheel1.onRollOver = useArrow;
                        pipes.pipe3.wheel2.onRollOver = useArrow2;
                        pipes.pipe3.wheel2.onRelease = wrongEnd;
                        bd3.fillRect(bd.rectangle, 0);
                        panChar = char;
                        _root.takeClick._visible = false;
                        delete this.sayFunction;
                        break;
                     case pipes.pipe4:
                        pipes.pipe4.wheel1.onRelease = beginPipe4;
                        pipes.pipe4.wheel1.onRollOver = useArrow;
                        pipes.pipe4.wheel2.onRollOver = useArrow2;
                        pipes.pipe4.wheel2.onRelease = wrongEnd;
                        bd4.fillRect(bd.rectangle, 0);
                        panChar = char;
                        _root.takeClick._visible = false;
                        delete this.sayFunction;
                        break;
                  }
                  p.water.water._alpha = 100;
               };
               delete p.onEnterFrame;
            }
         };
      }
   };
}
function allPipesOff()
{
   _root.trc("all pipes off");
   steamHit.id = "nohit";
   char.avatar.completeEvent("shipwreck_freedStubbs");
   delete mc4.onEnterFrame;
   panChar = char1;
   var wait = 0;
   _root.takeClick._visible = true;
   pipe1.onEnterFrame = function()
   {
      wait++;
      if(wait > 45)
      {
         _root.manualSay(char1, "Thank you so much!");
         char1.sayFunction = function()
         {
            panChar = char;
            _root.takeClick._visible = false;
            setupFinalConversation();
         };
         delete pipe1.onEnterFrame;
      }
   };
}
function setupFinalConversation()
{
   char1Block._visible = true;
   delete p1.onEnterFrame;
   char1.action("type");
   steamHit.id = "nohit";
   char1Block.onRollOver = function()
   {
      char1.action("stand");
      char1._xscale = 100;
      this._visible = false;
      delete this.onRollOver;
   };
   char1.talkyText = "Thanks for getting\nthe steam off. Now\nI can fix the ship.";
   char1.targetFunction = function()
   {
      char1._xscale = 100;
      _root.takeClick._visible = true;
      delete char1.targetFunction;
   };
   char1.sayFunction = function()
   {
      _root.takeClick._visible = false;
      char1.onPress();
      char1.interaction = "chat";
      char1.q1 = "It's too late to\nfix the ship!";
      char1.a1 = "There’s still hope...\n I can still save\nthe Pequod!";
      char1.q2 = "It’s taken on too\nmuch water. It’s\ngoing down!";
      char1.a2 = "Only the captain can\norder me off this ship.";
      char1.q3 = "Oh, uh, the captain\ntold me to come down here\nand tell you to leave.";
      char1.a3 = "Well, if Captain Boomer\nsays so...";
      char1.askFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char1.talkyText = "Let's get out of here!";
            _root.manualSay(char1, "Let's get out of here!");
            char1.sayFunction = function()
            {
               sharedContent.completeStage();
               delete this.sayFunction;
            };
         };
      };
   };
}
function completeCircuit()
{
   pressureOff = true;
   this.spinSpeed = 6;
   this.onEnterFrame = spinWheel;
   var thePipe;
   switch(this)
   {
      case pipes.pipe1.wheel2:
         thePipe = pipe1;
         break;
      case pipes.pipe2.wheel2:
         thePipe = pipe2;
         break;
      case pipes.pipe3.wheel2:
         thePipe = pipe3;
         break;
      case pipes.pipe4.wheel2:
         thePipe = pipe4;
         break;
   }
   thePipe.masker.stop();
   thePipe.masker.onEnterFrame = function()
   {
      if(thePipe.masker._currentframe < thePipe.masker._totalframes - 4)
      {
         thePipe.masker.gotoAndStop(thePipe.masker._currentframe + 3);
      }
      else
      {
         thePipe.masker.gotoAndPlay(thePipe.masker._totalframes - 1);
         delete this.onEnterFrame;
      }
   };
   delete this.onRollOver;
   delete this.onRelease;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 2200;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Engine Room S3";
roomNo = 580;
var matrix1 = new flash.geom.Matrix();
var pipe1 = pipes.pipe1.water;
var bd;
var mc1;
pipe1.masker.stop();
var pipe2 = pipes.pipe2.water;
var bd2;
var mc2;
pipe2.masker.stop();
var pipe3 = pipes.pipe3.water;
var bd3;
var mc3;
pipe3.masker.stop();
var pipe4 = pipes.pipe4.water;
var bd4;
var mc4;
pipe4.masker.stop();
var waterFlowing = false;
var currentPipe = 0;
var pipesLeft = 4;
var pressureOff = false;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
