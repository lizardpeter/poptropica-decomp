function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandCharlie/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 6238993, 2429702, "open", "wkgloop01", "wkgloop02", 1, "wkgloop02", "wkgloop02", "wkgloop02", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 7489323, "open", "wkmsgloop", "freckles", 1, "wkmsgloop", "wkmsgloop", 1, 1, 1, "wkmsgloop", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 16106581, "open", "wkolmale", 1, 1, "wkolmale", "wkolmale", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 16113531, "open", "steamSully", 1, 1, "wkolfemale", "wkolfemale", 1, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("charlie_rescuedAugustus"))
   {
      delete char1.onEnterFrame;
      delete char1.onPress;
      delete char1.onRollOver;
      char1._visible = false;
      delete char2.onEnterFrame;
      delete char2.onPress;
      delete char2.onRollOver;
      char2._visible = false;
      delete char3.onEnterFrame;
      delete char3.onPress;
      delete char3.onRollOver;
      char3._visible = false;
      delete char4.onEnterFrame;
      delete char4.onPress;
      delete char4.onRollOver;
      char4._visible = false;
      currStage = 10;
   }
   else
   {
      delete char1.onEnterFrame;
      char1.onPress = char1Press;
      showFirstConversation();
   }
   char4._xscale = char4._yscale = char4.charScale = 50;
   char3._xscale = char3._yscale = char3.charScale = 50;
   char2.interaction = "phrase";
   char2.talkyText = "Oh, my dear, sweet boy.\nGet him out of there!";
   char3.interaction = "phrase";
   char3.talkyText = "Augustus Gloop!\nAugustus Gloop!";
   char4.interaction = "phrase";
   char4.talkyText = "The great big\ngreedy nincompoop!";
   mound.setMask(testMask);
   wheel.spinSpeed = 6;
   bigOvenBtn1.onPress();
   smallOvenBtn.onPress();
   chocolateBtn.onPress();
   peanuts1.runPeanuts();
   peanuts2.runPeanuts();
   fruits1.cNum = 2;
   fruits2.cNum = 1;
   fruits1.runFruits();
   fruits2.runFruits();
   teethDown();
   mound._visible = false;
}
function init2()
{
}
function showFirstConversation()
{
   _root.takeClick._visible = true;
   panChar = char1;
   _root.manualSay(char1, "Help! Get me\nout of here!");
   char1.sayFunction = function()
   {
      panChar = char;
      _root.takeClick._visible = false;
      delete this.sayFunction;
   };
}
function die()
{
   _root.popup("Charlie/loseScreen.swf", true, false, true);
}
function doQuit()
{
   char.loadScene("FudgeRoom", 1204, 466, "Charlie");
}
function doRetry()
{
   char.loadScene("FudgeRoom", 1204, 466, "Charlie");
}
function moundEF()
{
   if(currStage == 1)
   {
      if(peanutsOn)
      {
         if(mound.peanuts._currentframe == 1)
         {
            if(mound._x < 824)
            {
               mound.peanuts.play();
            }
         }
      }
      if(movingLeft)
      {
         if(mound._x > 260)
         {
            mound._x -= conveyorSpeed;
            char1._x -= conveyorSpeed;
         }
         else
         {
            secondDrop();
            delete this.onEnterFrame;
         }
      }
      else if(mound._x < 1643)
      {
         mound._x += conveyorSpeed;
         char1._x += conveyorSpeed;
      }
   }
   if(currStage == 2)
   {
      if(fruitOn)
      {
         if(mound.orangeFruit._currentframe == 1)
         {
            if(mound._x > 505 && mound._x < 600)
            {
               mound.orangeFruit.play();
            }
         }
         if(mound.purpleFruit._currentframe == 1)
         {
            if(mound._x > 866 && mound._x < 966)
            {
               mound.purpleFruit.play();
            }
         }
      }
      if(redFireOn)
      {
         if(smallOvenOn)
         {
            if(char1._x > 1280)
            {
               die();
            }
         }
         else if(char1._x > 1280)
         {
            die();
         }
      }
      else if(!smallOvenOn)
      {
         if(char1._x > 1200 && char1._x < 1425)
         {
            die();
         }
      }
      if(mound._x < 1665)
      {
         mound._x += conveyorSpeed;
         char1._x += conveyorSpeed;
      }
      else
      {
         thirdDrop();
         delete this.onEnterFrame;
      }
   }
   if(currStage == 3)
   {
      if(bigOvenOn)
      {
         if(char1._x > 980 && char1._x < 1020)
         {
            die();
         }
         if(char1._x > 610 && char1._x < 650)
         {
            die();
         }
      }
      else
      {
         if(char1._x > 1130 && char1._x < 1170)
         {
            die();
         }
         if(char1._x > 790 && char1._x < 830)
         {
            die();
         }
         if(char1._x > 450 && char1._x < 490)
         {
            die();
         }
      }
      if(mound._x > 320)
      {
         mound._x -= conveyorSpeed;
         char1._x -= conveyorSpeed;
      }
      else
      {
         standUp();
         delete this.onEnterFrame;
      }
   }
}
function firstDrop() /*: 6 */
{
   panChar = char1;
   caurina.transitions.Tweener.addTween(char1, {_y: 880, time: 0.5, delay: 0.5, transition: "easeInSine", onComplete: startStage1});
}
function startStage1()
{
   char1._rotation = 20;
   char1.action("sitSleepLoop");
   mound._visible = true;
   mound.onEnterFrame = moundEF;
   var wait = 0;
   char1.onEnterFrame = function()
   {
      wait++;
      if(wait > 30)
      {
         panChar = char;
         delete this.onEnterFrame;
      }
   };
}
function secondDrop() /*: 5 */
{
   mound._visible = false;
   mound._x = 302;
   mound._y = 1219;
   mound._xscale = -100;
   char1._rotation = 0;
   char1._xscale = -100;
   char1.action("falling");
   caurina.transitions.Tweener.addTween(char1, {_y: 1259, time: 0.5, transition: "easeInSine", onComplete: startStage2});
}
function startStage2()
{
   currStage = 2;
   char1._xscale = -100;
   char1._rotation = -20;
   char1.action("sitSleepLoop");
   mound._visible = true;
   mound.onEnterFrame = moundEF;
}
function thirdDrop() /*: 5 */
{
   mound._visible = false;
   mound._x = 1650;
   mound._y = 1643;
   mound._xscale = 100;
   char1._rotation = 0;
   char1._xscale = 100;
   char1.action("falling");
   caurina.transitions.Tweener.addTween(char1, {_y: 1683, time: 0.5, transition: "easeInSine", onComplete: startStage3});
}
function startStage3()
{
   currStage = 3;
   char1._xscale = 100;
   char1._rotation = 20;
   char1.action("sitSleepLoop");
   mound._visible = true;
   mound.onEnterFrame = moundEF;
}
function standUp()
{
   _root.takeClick._visible = true;
   currStage = 4;
   mound._visible = false;
   char1._xscale = 100;
   char1._rotation = 0;
   char1.action("stand");
   this.onEnterFrame = function()
   {
      if(char1._y < baseGround)
      {
         char1._x -= 1;
         char1._y += 15;
      }
      else
      {
         char1._y = baseGround;
         char.avatar.completeEvent("charlie_rescuedAugustus");
         panChar = char1;
         _root.manualSay(char1, "Whoa, that was a wild ride.");
         char1.sayFunction = function()
         {
            var wait = 0;
            this.onEnterFrame = function()
            {
               wait++;
               if(wait == 20)
               {
                  panChar = bigOvenBtn1;
                  char2.canRun = true;
                  char2.maxSpeed = char2.runMaxSpeed - 8;
                  char3.canRun = true;
                  char3.maxSpeed = char3.runMaxSpeed - 14;
                  char4.canRun = true;
                  char4.maxSpeed = char4.runMaxSpeed - 14;
               }
               if(wait > 50)
               {
                  char2.clickClipTarget(hallExit);
                  _root.manualSay(char2, "My boy!");
                  char2.reachedTargetFunction = function()
                  {
                     _root.manualSay(char3, "Out he comes! And now!\nBy grace! A miracle\nhas taken place!");
                     char3.sayFunction = function()
                     {
                        _root.manualSay(char4, "This boy, who only\njust before was loathed by\nmen from shore to shore!");
                        char4.sayFunction = function()
                        {
                           _root.manualSay(char3, "This greedy brute, this\nlouse's ear is loved by\npeople everywhere!");
                           char3.sayFunction = function()
                           {
                              var wait = 0;
                              char1.onEnterFrame = function()
                              {
                                 wait++;
                                 if(wait > 30)
                                 {
                                    char3.clickClipTarget(hallExit);
                                    char4.clickClipTarget(hallExit);
                                    char4.reachedTargetFunction = function()
                                    {
                                       delete char1.onEnterFrame;
                                       delete char1.onPress;
                                       delete char1.onRollOver;
                                       char1._visible = false;
                                       delete char2.onEnterFrame;
                                       delete char2.onPress;
                                       delete char2.onRollOver;
                                       char2._visible = false;
                                       delete char3.onEnterFrame;
                                       delete char3.onPress;
                                       delete char3.onRollOver;
                                       char3._visible = false;
                                       delete char4.onEnterFrame;
                                       delete char4.onPress;
                                       delete char4.onRollOver;
                                       char4._visible = false;
                                       panChar = char;
                                       _root.takeClick._visible = false;
                                    };
                                    delete this.onEnterFrame;
                                 }
                              };
                           };
                           delete this.sayFunction;
                        };
                        delete this.sayFunction;
                     };
                  };
                  delete this.onEnterFrame;
               }
            };
            delete this.sayFunction;
         };
         delete this.onEnterFrame;
      }
   };
}
function char1Press()
{
   switch(currStage)
   {
      case 0:
         _root.manualSay(char1, "Get me out of here!");
         break;
      case 1:
      case 2:
      case 3:
         _root.manualSay(char1, "Get me out of here!");
         char1.action("sitSleepLoop");
         break;
      case 4:
         _root.manualSay(char1, "That was close, thanks.");
         break;
   }
}
function teethDown() /*: 5 */
{
   caurina.transitions.Tweener.addTween(masher.teeth, {_y: 356, time: 0.25, transition: "easeInSine", onComplete: teethUp});
}
function teethUp() /*: 6 */
{
   if(currStage == 1 && char1._x < 505 && char1._x > 310)
   {
      die();
   }
   else
   {
      caurina.transitions.Tweener.addTween(masher.teeth, {_y: 261, time: 1, delay: 0.5, transition: "linear", onComplete: teethDown});
   }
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
      this.spinSpeed = 6;
      delete this.onEnterFrame;
   }
}
function delayReset(b)
{
   var wait = 0;
   b.onEnterFrame = function()
   {
      wait++;
      if(wait > 300)
      {
         this.delayReset = true;
         this.onPress();
         delete this.onEnterFrame;
      }
   };
}
function smallOvenDelayReset()
{
   var wait = 0;
   smallOvenBtn.onEnterFrame = function()
   {
      wait++;
      if(wait > 300)
      {
         if(f1._currentframe > 21 && f1._currentframe < 25 && f2._currentframe > 21 && f2._currentframe < 25)
         {
            f1.gotoAndPlay("blueBig");
            f2.gotoAndPlay("blueBig");
            smallOvenOn = false;
         }
         delete this.onEnterFrame;
      }
   };
}
baseGround = 1765;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fudge Room";
roomNo = 723;
oompaScale = 60;
medalNum = 1031;
goldenTicketNum = 700;
silverCoinNum = 701;
wonkasCane = 702;
walnut = 703;
whippedCream = 704;
fizzyLiftDrink = 705;
loadSharedContent();
var masherOn = true;
var peanutsOn = true;
var fruitOn = true;
var chocolateOn = false;
var bigOvenOn = true;
var smallOvenOn = true;
var redFireOn = true;
var currStage = 0;
var movingLeft = true;
var conveyorSpeed = 3;
_root.makeBackdrop();
_root.makeBackground();
_root.makeBitmap(_root.camera.scene.midBGVector, _root.camera.scene, midbg, rightLimit, downLimit, true, 1286142);
_root.makeForeground();
_root.loadSceneChars(4);
var loseText = "Sorry, but Agustus didn't make it. Want to try again?";
rightArrowBtn.onRollOver = leftArrowBtn.onRollOver = _root.useArrow;
leftArrowBtn.onPress = function()
{
   this.play();
   if(!movingLeft)
   {
      movingLeft = true;
   }
};
rightArrowBtn.onPress = function()
{
   this.play();
   if(movingLeft)
   {
      movingLeft = false;
   }
};
redFireBtn.onRollOver = blueFireBtn.onRollOver = _root.useArrow;
redFireBtn.onPress = function()
{
   this.play();
   if(!redFireOn)
   {
      redFireOn = true;
      if(smallOvenOn)
      {
         f1.gotoAndPlay("startBig");
         f2.gotoAndPlay("startSmall");
      }
      else
      {
         f1.gotoAndPlay("startSmall");
         f2.gotoAndPlay("startBig");
      }
   }
};
blueFireBtn.onPress = function()
{
   this.play();
   if(redFireOn)
   {
      redFireOn = false;
      if(smallOvenOn)
      {
         smallOvenDelayReset();
         f1.gotoAndPlay("blueSmall");
         f2.gotoAndPlay("blueSmall");
      }
      else
      {
         f1.gotoAndPlay("blueBig");
         f2.gotoAndPlay("blueBig");
      }
   }
};
smallOvenBtn.onRollOver = _root.useArrow;
smallOvenBtn.onPress = function()
{
   this.play();
   if(smallOvenOn)
   {
      if(redFireOn)
      {
         f1.gotoAndPlay("startSmall");
         f2.gotoAndPlay("startBig");
      }
      else
      {
         f1.gotoAndPlay("blueBig");
         f2.gotoAndPlay("blueBig");
      }
      smallOvenOn = false;
   }
   else
   {
      if(redFireOn)
      {
         f1.gotoAndPlay("startBig");
         f2.gotoAndPlay("startSmall");
      }
      else
      {
         smallOvenDelayReset();
         f1.gotoAndPlay("blueSmall");
         f2.gotoAndPlay("blueSmall");
      }
      smallOvenOn = true;
   }
};
bigOvenBtn1.onRollOver = _root.useArrow;
bigOvenBtn2.onRollOver = _root.useArrow;
bigOvenBtn3.onRollOver = _root.useArrow;
bigOvenBtn1.onPress = bigOvenBtn2.onPress = bigOvenBtn3.onPress = function()
{
   this.play();
   if(bigOvenOn)
   {
      f4.gotoAndPlay("startBig");
      f5.gotoAndPlay("startBig");
      f6.gotoAndPlay("startBig");
      f7.gotoAndPlay("startSmall");
      f8.gotoAndPlay("startSmall");
      bigOvenOn = false;
   }
   else
   {
      f4.gotoAndPlay("startSmall");
      f5.gotoAndPlay("startSmall");
      f6.gotoAndPlay("startSmall");
      f7.gotoAndPlay("startBig");
      f8.gotoAndPlay("startBig");
      bigOvenOn = true;
   }
};
chocolateBtn.onRollOver = _root.useArrow;
chocolateBtn.onPress = function()
{
   if(this.delayReset)
   {
      this.delayReset = false;
   }
   else
   {
      this.play();
   }
   if(chocolateOn)
   {
      delayReset(this);
      chocolateOn = false;
      fudge1.gotoAndPlay("endFlow");
      fudge2.gotoAndPlay("endFlow");
   }
   else
   {
      delete this.onEnterFrame;
      chocolateOn = true;
      fudge1.gotoAndPlay("startFlow");
      fudge2.gotoAndPlay("startFlow");
   }
};
peanutsBtn.onRollOver = _root.useArrow;
peanutsBtn.onPress = function()
{
   if(this.delayReset)
   {
      this.delayReset = false;
   }
   else
   {
      this.play();
   }
   if(peanutsOn)
   {
      delayReset(this);
      peanutsOn = false;
      peanuts1.running = false;
      peanuts2.running = false;
   }
   else
   {
      delete this.onEnterFrame;
      peanutsOn = true;
      peanuts1.runPeanuts();
      peanuts2.runPeanuts();
   }
};
fruitBtn.onRollOver = _root.useArrow;
fruitBtn.onPress = function()
{
   if(this.delayReset)
   {
      this.delayReset = false;
   }
   else
   {
      this.play();
   }
   if(fruitOn)
   {
      delayReset(this);
      fruitOn = false;
      fruits1.running = false;
      fruits2.running = false;
   }
   else
   {
      delete this.onEnterFrame;
      fruitOn = true;
      fruits1.runFruits();
      fruits2.runFruits();
   }
};
masherBtn.onRollOver = _root.useArrow;
masherBtn.onPress = function() /*: 5 */
{
   if(this.delayReset)
   {
      this.delayReset = false;
   }
   else
   {
      this.play();
   }
   if(masherOn)
   {
      delayReset(this);
      caurina.transitions.Tweener.addTween(masher.teeth, {_y: 261, time: 1, transition: "linear"});
      masherOn = false;
   }
   else
   {
      delete this.onEnterFrame;
      teethDown();
      masherOn = true;
   }
};
wheel.onRollOver = _root.useArrow;
wheel.onPress = function()
{
   wheel.onEnterFrame = spinWheel;
   if(currStage == 0)
   {
      currStage = 1;
      firstDrop();
   }
};
