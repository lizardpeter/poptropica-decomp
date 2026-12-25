function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 8421504, "open", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", 1, "bambooCane", 1, "MTHbasho");
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   if(char.avatar.checkEvent("japan_finalTraining"))
   {
      replaying = true;
   }
   else
   {
      setExitClick();
   }
   checkAndGetNinjaItems();
}
function init2()
{
   candleLight._visible = false;
   _root.ninjaMenu._visible = false;
   _root.takeClick._visible = true;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait > 15)
      {
         delete onEnterFrame;
         startTraining0();
      }
   };
}
function checkAndGetNinjaItems()
{
   for(i = 304; i <= 309; i++)
   {
      if(!char.avatar.checkItem(i))
      {
         char.avatar.getItem(i);
      }
   }
}
function giveTraining(trainingText, cardNum)
{
   if(cardNum)
   {
      _root.ninjaTrainingItem = cardNum;
   }
   _root.ninjaTrainingText = trainingText;
   _root.popup("Japan/training.swf", true, false, true);
}
function startTraining0()
{
   char1.interaction = "phrase";
   char1.talkyText = "Put on your ninja garb.";
   _root.takeClick._visible = false;
   if(replaying)
   {
      delete passNinjaSuitTraining;
      giveTraining("You have already completed your training, but you can repeat the exercises as many times as you like. Feel free to leave at any time.");
      continueTraining = function()
      {
         startTraining1();
      };
   }
   else
   {
      giveTraining("Now your training begins. I have placed all the tools you will need in your bag.");
      continueTraining = function()
      {
         giveTraining("First, a ninja wears clothing designed for stealth and agility. Now put on your ninja garb!", ninjaOutfitsNum);
         delete continueTraining;
      };
   }
}
function passNinjaSuitTraining()
{
   onEnterFrame = function()
   {
      if(!pausedGame)
      {
         delete onEnterFrame;
         startTraining1();
      }
   };
}
function startTraining1()
{
   char1.interaction = "phrase";
   char1.talkyText = "Reach the red ribbon\nin the the far tree.";
   giveTraining("Let's move on. The shuko are handheld claws that allow you to cling to and jump from walls. They are equipped at all times. Try reaching the red ribbon in the far tree by jumping off the trunks of the trees.", shukoNum);
   continueTraining = function()
   {
      setReachBranch();
   };
}
function setReachBranch()
{
   ribbonRed.onEnterFrame = function()
   {
      if(char.avatar.hit.hitTest(this))
      {
         delete this.onEnterFrame;
         startTraining2();
      }
   };
}
function startTraining2()
{
   char1.interaction = "phrase";
   char1.talkyText = "Put out the candle\nand drop the bag.";
   _root.ninjaMenu._visible = true;
   giveTraining("Excellent! Remember, the Shuko are always equipped. You can equip additional tools from the menu at the bottom left of the screen.");
   continueTraining = function()
   {
      giveTraining("Equip your throwing stars and then tap the spacebar to throw them in the direction of the cursor. Try putting out the candle and dropping the bag of rice.", throwingStarsNum);
      continueTraining = function()
      {
         setCandle();
         setSack();
      };
   };
}
function setCandle()
{
   candleLight._visible = true;
   candleLight.onEnterFrame = function()
   {
      this._xscale = this._yscale = Math.random() * 20 + 90;
   };
   candle.starHit = true;
   candle.starHitFunction = function()
   {
      this.starHit = false;
      candleLight._visible = false;
   };
}
function setSack()
{
   sackRope.starHit = true;
   sackRope.starHitFunction = function()
   {
      this.starHit = false;
      this._visible = false;
      dropSack();
   };
   sackRope.onEnterFrame = function()
   {
      if(!this.starHit && !candle.starHit)
      {
         this.wait = 0;
         _root.takeClick._visible = true;
         sharedContent.throwingObject = false;
         sharedContent.throwPan.removeMovieClip();
         panChar = char;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               startTraining3();
            }
         };
      }
   };
}
function dropSack()
{
   sack.vy = 0;
   sack.onEnterFrame = function()
   {
      this.vy += gravity;
      this._y += this.vy;
      if(this._y > baseGround)
      {
         this._y = baseGround;
         delete this.onEnterFrame;
      }
   };
}
function startTraining3()
{
   char1.interaction = "phrase";
   char1.talkyText = "Hit the dummy in the\ntree with a smoke bomb.";
   giveTraining("Very good! Remember that throwing stars are best used for stealth, not combat. The best strategy is to remain unseen.");
   continueTraining = function()
   {
      giveTraining("Now equip your smoke bombs and then tap the spacebar to throw them in the direction of the cursor. Smoke bombs can temporarily blind your enemies. Try hitting the dummy in the far tree.", smokeBombsNum);
      continueTraining = function()
      {
         setBombTarget();
      };
   };
}
function setBombTarget()
{
   char2.isEnemy = true;
   char2.onEnterFrame = function()
   {
      if(this.isBlinded)
      {
         this.isEnemy = false;
         this.wait = 0;
         _root.takeClick._visible = true;
         sharedContent.throwingObject = false;
         sharedContent.throwPan.removeMovieClip();
         panChar = char;
         this.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 30)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               startTraining4();
            }
         };
      }
   };
}
function startTraining4()
{
   char1.interaction = "phrase";
   char1.talkyText = "Defend yourself!";
   giveTraining("Nice work. Blinding an enemy can give you a few seconds of time to sneak by.");
   continueTraining = function()
   {
      giveTraining("Let's move on to the bo staff. With the staff equipped, tapping spacebar will start a defensive spin when you are standing still. Now defend yourself!", boStaffNum);
      continueTraining = function()
      {
         setFruit();
      };
   };
}
function setFruit()
{
   _root.takeClick._visible = true;
   panChar = char1;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 30)
      {
         startFruit();
      }
      if(wait > 60)
      {
         delete onEnterFrame;
         panChar = char;
         _root.takeClick._visible = false;
      }
   };
}
function startFruit()
{
   createEmptyMovieClip("fruitCheck", getNextHighestDepth());
   fruitCheck.wait = 45;
   fruitCheck.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 45)
      {
         this.wait = 0;
         fruit = attachMovie("Fruit", "fruit" + getNextHighestDepth(), getNextHighestDepth());
         fruit._x = char1._x;
         fruit._y = char1._y - 50;
         fruit.vx = -20;
         fruit._rotation = Math.random() * 360;
         char1.action("throw");
         fruit.onEnterFrame = moveFruit;
      }
   };
}
function moveFruit()
{
   this._x += this.vx;
   if(this._x < 0 || this._x > rightLimit)
   {
      this.removeMovieClip();
   }
   if(!this.hasHit && this.hitTest(char.avatar.hit))
   {
      this.hasHit = true;
      if(char.ninjaBlocking)
      {
         _root.takeClick._visible = true;
         this.vx *= -1;
         fruitCheck.wait = 0;
         fruitCheck.onEnterFrame = function()
         {
            this.wait++;
            if(this.wait > 60)
            {
               delete this.onEnterFrame;
               _root.takeClick._visible = false;
               startTraining5();
            }
         };
      }
      else
      {
         char.hitChar(-2, -10, -10, "splat");
         this.removeMovieClip();
      }
   }
}
function startTraining5()
{
   char1.interaction = "phrase";
   char1.talkyText = "Vault to that nearest branch\nand reach the blue ribbon.";
   giveTraining("Tap the spacebar while running with the bo staff to vault. The faster you're running, the higher the vault. Vault up to that nearest branch and reach the blue ribbon.", boStaffNum);
   continueTraining = function()
   {
      setVault();
   };
}
function setVault()
{
   ribbonBlue.onEnterFrame = function()
   {
      if(char.avatar.hit.hitTest(this))
      {
         delete this.onEnterFrame;
         startTraining6();
      }
   };
}
function startTraining6()
{
   char1.interaction = "phrase";
   char1.talkyText = "Grapple swing from the hook.";
   giveTraining("You're almost there! Next is the grappling hook. Like the shuko, your grappling hook is always equipped. If you see a metal ring, click on it to start swinging, then click again to release. Give it a try.", grapplingHookNum);
   continueTraining = function()
   {
      setGrapple();
   };
}
function setGrapple()
{
   createEmptyMovieClip("grappleCheck", getNextHighestDepth());
   grappleCheck.onEnterFrame = function()
   {
      if(sharedContent.ninjaGrapple._visible)
      {
         this.onEnterFrame = function()
         {
            if(!sharedContent.ninjaGrapple._visible)
            {
               delete this.onEnterFrame;
               startTraining7();
            }
         };
      }
   };
}
function startTraining7()
{
   char1.interaction = "phrase";
   char1.talkyText = "Well done.";
   if(replaying)
   {
      giveTraining("Well done. You're getting better with each training session.");
      continueTraining = function()
      {
         endReplay();
      };
   }
   else
   {
      giveTraining("You have mastered the tools of the ninja. But can you master yourself? Meet me at the stone wall near my hut for your final training mission!");
      continueTraining = function()
      {
         endTraining();
      };
   }
}
function endTraining()
{
   char.avatar.completeEvent("japan_finalTraining");
   panChar = char1;
   _root.takeClick._visible = true;
   char1.clickClipTarget(bashoTarget);
   char1.reachedTargetFunction = function()
   {
      panChar = char;
      _root.takeClick._visible = false;
   };
   exitClick.targetFunction = function()
   {
      char.exitRoom(this);
   };
}
function endReplay()
{
   panChar = char1;
   _root.takeClick._visible = true;
   char1.clickClipTarget(bashoTarget);
   char1.reachedTargetFunction = function()
   {
      panChar = char;
      _root.takeClick._visible = false;
   };
}
function setExitClick()
{
   leavingText = "If you leave now, you will\nhave to start your training\nover another time.";
   char1.q2 = "I want to leave.";
   char1.a2 = "Very well.";
   char1.q3 = "Let's keep training.";
   char1.a3 = "Excellent.";
   char1.askFunction2 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction2 = function()
   {
      char.exitRoom(exitClick);
   };
   char1.askFunction3 = function()
   {
      char1.interaction = "phrase";
      char1.talkyText = savedTalkyText;
   };
   exitClick.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char1.interaction = "phrase";
      if(char1.talkyText != leavingText)
      {
         savedTalkyText = char1.talkyText;
      }
      char1.onPress();
      char1.talkyText = leavingText;
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char1.interaction = "chat";
         char1.onPress();
         _root.takeClick._visible = false;
      };
   };
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Ninja Training";
roomNo = 451;
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
medalNum = 1019;
numSceneChars = 2;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(1);
