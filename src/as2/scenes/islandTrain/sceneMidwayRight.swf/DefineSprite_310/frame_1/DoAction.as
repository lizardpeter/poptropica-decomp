function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 15162414, "squint", "thinking", 1, "mtPoliceman", 1, "mtPoliceman", "mtPoliceman", 1, "mtPoliceman", 1, "mtPoliceman");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 15162414, "squint", "thinking", 1, "mtPoliceman", 1, "mtPoliceman", "mtPoliceman", 1, "mtPoliceman", 1, "mtPoliceman");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11892529, 4470824, "squint", "fisherman", "shadow2", 1, "mtJuggler", "mtJuggler", "mtJuggler", 1, 1, 1, "mtJuggler");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11892529, 4470824, "squint", "fisherman", "shadow2", 1, "mtJuggler", "mtJuggler", "mtJuggler", 1, 1, 1, "mtJuggler");
   char4.avatar.nextFrame();
   char4._xscale *= -1;
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11892529, 4470824, "squint", "fisherman", "shadow2", 1, "mtJuggler", "mtJuggler", "mtJuggler", 1, 1, 1, "mtJuggler");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11892529, 4470824, "squint", "fisherman", "shadow2", 1, "mtJuggler", "mtJuggler", "mtJuggler", 1, 1, 1, "mtJuggler");
   char6.avatar.nextFrame();
   char6._xscale *= -1;
   char7.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16703704, 15127808, "squint", "aphrodite", 0, 0, "MTfReporter", "MTfReporter", "MtfReporter", 1, "notepadPaper", 1, 1);
   char7.avatar.nextFrame();
   char7._xscale *= -1;
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 4470824, "squint", 14, "shadow2", 1, "mtFeeder", "mtFeeder", "MTeiffel", 1, "mtFeeder", "dinerCook", 1);
   char8.avatar.nextFrame();
   char8._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   delete char3.onRollOver;
   delete char3.onPress;
   delete char4.onRollOver;
   delete char4.onPress;
   delete char5.onRollOver;
   delete char5.onPress;
   delete char6.onRollOver;
   delete char6.onPress;
   setupJugglers();
   if(!char.avatar.checkEvent("train_mid1ChaseStarted"))
   {
      palaceDoor.onEnterFrame = onPalaceDoorEF;
   }
   else
   {
      char7._visible = false;
      palaceDoor.gotoAndStop("closed");
      guardsStarted = true;
   }
   char1.canRun = true;
   char1.checkHits = true;
   char2.canRun = true;
}
function init2()
{
}
function onPalaceDoorEF()
{
   if(char._x < 4000)
   {
      _root.takeClick._visible = true;
      panChar = char7;
      char.airControl = false;
      char.mouseFollow = false;
      char7.sayFunction = function()
      {
         char7.sayFunction = function()
         {
            char7.action("cry");
            palaceDoor.onEnterFrame = function()
            {
               if(char7.charState == "stand")
               {
                  char7.canRun = true;
                  char7.clickClipTarget(leMondeTarget);
                  char7.reachedTargetFunction = function()
                  {
                     char.avatar.completeEvent("train_mid1ChaseStarted");
                     char7._visible = false;
                     panChar = char;
                     wait = 0;
                     palaceDoor.onEnterFrame = function()
                     {
                        wait++;
                        if(wait > 60)
                        {
                           _root.manualSay(char, "Uh oh, I'd better\nget out of reach!");
                           char.sayFunction = function()
                           {
                              _root.takeClick._visible = false;
                              guardsStarted = true;
                              delete this.sayFunction;
                           };
                           delete this.onEnterFrame;
                        }
                     };
                     delete this.reachedTargetFunction;
                  };
                  this.onEnterFrame = function()
                  {
                     if(char7._x < this._x)
                     {
                        this.play();
                        char7._visible = false;
                        delete this.onEnterFrame;
                     }
                  };
               }
            };
            delete this.sayFunction;
         };
         _root.manualSay(char7, "I'm being chased by that\nperson by the lions! ");
      };
      _root.manualSay(char7, "Guards! Help me!");
      delete this.onEnterFrame;
   }
}
function setupJugglers()
{
   for(var _loc4_ = 0; _loc4_ < centerXArray.length; _loc4_++)
   {
      for(_loc3_ = 0; _loc3_ < numOfObjects; _loc3_++)
      {
         _loc2_ = this.attachMovie(objectsArray[_loc4_], "o" + _loc4_ + _loc3_, this.getNextHighestDepth());
         jugArray.push(_loc2_);
         _loc2_._rotation = 90 * (_loc3_ + 1);
         _loc2_.centerX = centerXArray[_loc4_];
         _loc2_.centerY = centerYArray[_loc4_];
         _loc2_.angle = _loc3_ * (6.283185307179586 / numOfObjects);
      }
   }
   this.onEnterFrame = onEF;
}
function onEF()
{
   if(char3.charState == "stand")
   {
      char3.action("discostart");
   }
   if(char4.charState == "stand")
   {
      char4.action("discostart");
   }
   if(char5.charState == "stand")
   {
      char5.action("discostart");
   }
   if(char6.charState == "stand")
   {
      char6.action("discostart");
   }
   if(char._x < 2900 || panChar != char)
   {
      for(_loc4_ = 0; _loc4_ < jugArray.length; _loc4_++)
      {
         _loc3_ = jugArray[_loc4_];
         _loc3_._x = Math.cos(_loc3_.angle) * radiusX + _loc3_.centerX;
         _loc3_._y = Math.sin(_loc3_.angle) * radiusY + _loc3_.centerY;
         _loc5_ = (_loc3_._x + -Math.cos(this.angle) * 400) / (_loc3_.centerX + radiusX);
         _loc3_._xscale = _loc3_._yscale = _loc5_ * 90;
         _loc3_._rotation += 10;
         _loc3_.angle += _loc3_._parent.speed;
         _loc3_.swapDepths(Math.round(_loc3_._xscale) + 100);
      }
   }
   if(char._x > 2900)
   {
      for(_loc3_ = 0; _loc3_ < 3; _loc3_++)
      {
         if(this["l" + (_loc3_ + 1)].active)
         {
            this["p" + (_loc3_ + 1)].id = "nohit";
            if(char.currentHit == this["p" + (_loc3_ + 1)])
            {
               char.ground = baseGround;
               char.currentHit = null;
            }
         }
         else
         {
            this["p" + (_loc3_ + 1)].id = "hit";
         }
      }
      lionCounter++;
      if(lionCounter == targetCounter - 25)
      {
         char8.action("throw");
         switch(currentLion)
         {
            case 1:
               char8._xscale = 100;
               food.gotoAndPlay("throw1");
               break;
            case 2:
               char8._xscale = 100;
               food.gotoAndPlay("throw2");
               break;
            case 3:
               char8._xscale = -100;
               food.gotoAndPlay("throw3");
               break;
         }
      }
      if(lionCounter == targetCounter - 13)
      {
         this["l" + currentLion].head.play();
         this["l" + currentLion].play();
      }
      if(lionCounter > targetCounter)
      {
         lionCounter = 0;
         targetCounter = randRange(50, 100);
         this["l" + currentLion].head.play();
         this["l" + currentLion].play();
         if(currentLion > 1)
         {
            currentLion--;
         }
         else
         {
            currentLion = 3;
         }
      }
   }
   if(guardsStarted)
   {
      char1.maxSpeed = char1.runMaxSpeed - 8;
      char2.maxSpeed = char2.runMaxSpeed - 8;
      if(char._x > 1725)
      {
         if(char._x > 2890 && char._x < 3700)
         {
            if(char._y > 1000)
            {
               char1.clickTarget(char._x, char._y);
            }
            else
            {
               char1.clickTarget(char._x, baseGround);
            }
         }
         else if(char._x > 1850)
         {
            char1.clickTarget(char._x, baseGround);
         }
         else
         {
            char1.clickTarget(char._x, char._y);
         }
      }
      if(char._x < 1725)
      {
         if(char._y > 950)
         {
            char2.clickTarget(char._x, char._y);
         }
      }
      if(char1.hitTest(char.hit))
      {
         _root.popup("Train/loseScreen.swf", true, false, true);
      }
      if(char2.hit.hitTest(char.hit))
      {
         _root.popup("Train/loseScreen.swf", true, false, true);
      }
   }
   snakePlatform._y = snakeCharmer._y + snakeCharmer.cobra._y + 20;
   talkCounter++;
   if(talkCounter > 200)
   {
      talkCounter = 0;
      guardTalk();
   }
}
function guardTalk()
{
   var _loc3_ = randRange(1, 4);
   var _loc2_ = undefined;
   switch(_loc3_)
   {
      case 1:
         _loc2_ = "You! Get down from there!";
         break;
      case 2:
         _loc2_ = "Just wait till I get\nmy hands on you!";
         break;
      case 3:
         _loc2_ = "Halt! Stop right there!";
         break;
      case 4:
         _loc2_ = "Not one more step!";
         break;
   }
   if(char._y < 1155)
   {
      if(char._x < 1725)
      {
         char2.talkHeight = char2._y - char._y - 30;
         _root.manualSay(char2, _loc2_);
      }
      else
      {
         if(char._y > 980)
         {
            char1.talkHeight = char1._y - char._y - 30;
         }
         else
         {
            char1.talkHeight = 300;
         }
         _root.manualSay(char1, _loc2_);
      }
   }
}
function doRetry()
{
   char.loadScene(_root.desc, 4287, 1305);
}
function doQuit()
{
   char.exitRoom(stationExit);
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Midway Right";
roomNo = 487;
var guardsStarted = false;
var numOfObjects = 4;
var objectsArray = ["snake", "sword", "torch", "knife"];
var radiusX = 60;
var radiusY = 210;
var centerXArray = [2285, 1900, 1530, 1080];
var centerYArray = [1060, 1060, 940, 940];
var speed = 0.1;
var jugArray = new Array();
var lionCounter = 0;
var targetCounter = 0;
var currentLion = 3;
var talkCounter = 0;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(8);
