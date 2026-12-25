function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0", "open", "pPharaoh", 1, 1, "MTHtownie03", "MTHtownie03", "MTHtownie03", 1, 1, 1, "MTHtownie03");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 13806194, "0x0x0", "casual", "curator", 1, 1, "MTHtownie04", "MTHtownie04", "MTHtownie04", 1, 1, 1, "MTHtownie04");
   char2.avatar.nextFrame();
   char3.createNPC(50, 50, 0, 0, "specific", 1, null, 13806194, 16105299, "casual", "MTHkappaFisher", 1, "MTHfisherman", 1, "MTHfisherman", "MTHfisherman", 1, "fishing3", 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16441545, 16105299, "open", 2, "sponsorCWMB2", 1, "MTHannie", "MTHkimono04", "MTHkimono04", 1, 1, "camera", 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16441545, 4664853, "open", 17, "", "MTHjack", "MTHjack", "MTHkimono05", "MTHkimono05", "MTHjack", 1, "MTHjack", 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 2500134, "open", "MTHshogunCasual", "pOutlaw_boys", "MTHshogunArmor", 1, "MTHshogunArmor", "MTHshogunArmor", 1, "katana2", 1, 1);
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, "0x0x0x0", "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13806194, 5592405, "open", "MTHforeman", "MTHbonsaiWoman", "MTHforeman", "MTHforeman", "MTHforeman", "MTHfisherman", 1, "mallet", 1, 1);
   char9.avatar.nextFrame();
   char10.createNPC(50, 50, 0, 0, "specific", 1, "undefined", 13806194, 2565413, "casual", "HunterGiveUp", "MTHbonsaiWoman", 1, "MTHbasho", "MTHfisherman", "MTHfisherman", 1, 1, 1, 1);
   char10.avatar.nextFrame();
   char11.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 0, "open", "MTHyokozuna", "pMunster", 1, "MTHyokozuna", "MTHyokozuna", 1, 1, 1, 1, "MTHyokozuna");
   char11.avatar.nextFrame();
   char11.makeSumo();
   char11._visible = false;
   _root.nextFrame();
}
function init()
{
   talkedToBasho = char.avatar.checkEvent("japan_talkedToBasho");
   kidsCaptured = char.avatar.checkEvent("japan_kidsCaptured");
   fixedBridge = char.avatar.checkEvent("japan_fixedBridge");
   caughtKappa = char.avatar.checkEvent("japan_caughtKappa");
   scissors._visible = false;
   if(fixedBridge)
   {
      setBridgeFixed();
      if(!char.avatar.checkItem(bonsaiScissorNum))
      {
         setScissors();
      }
   }
   else
   {
      char9.interaction = "phrase";
      char9.talkyText = addLineBreaks("Watch your step. This bridge is in pretty rough shape. It won’t hold too many of us at once.");
      char10.interaction = "phrase";
      char10.talkyText = addLineBreaks("We’re never going to be able to fix this bridge with the tools we have.");
   }
   char1.interaction = "phrase";
   if(talkedToBasho)
   {
      char1.talkyText = addLineBreaks("I didn’t see any ninja master, and if I did, I wouldn’t tell you.");
   }
   else
   {
      char1.talkyText = addLineBreaks("I've heard the samurai do terrible things to the prisoners in that fortress.");
   }
   char2.interaction = "phrase";
   if(talkedToBasho)
   {
      char2.talkyText = addLineBreaks("Ninjas, samurai -- forget it, I’m going home. It’s too dangerous to walk the streets anymore.");
   }
   else
   {
      char2.talkyText = addLineBreaks("I'd hate to run afoul of the shogun. That's why I always carry my passport!");
   }
   if(caughtKappa)
   {
      setCaughtKappa();
   }
   else
   {
      char3.interaction = "phrase";
      char3.talkyText = addLineBreaks("No one believes me that a kappa lives in this river. I'll show them when I catch it!");
   }
   char1.checkHits = char10.checkHits = true;
   char1.chooseTarget = char10.chooseTarget = function()
   {
      if(!this.engaged && !this.following && this.charState == "stand" && Math.random() * 120 < 1)
      {
         this.targetX = this.maxLeft + (this.maxRight - this.maxLeft) * Math.random();
         this.targetHor = true;
         if(char.targetPlayer == this)
         {
            _root.hideMenu();
         }
      }
   };
}
function init2()
{
   if(!kidsCaptured)
   {
      _root.takeClick._visible = true;
      char._x = 3763;
      char._y = 970;
      char.clickClipTarget(speakTarget);
      speakTarget.targetFunction = function()
      {
         startShogun();
      };
   }
   else
   {
      hideShogunCaptureParty();
   }
}
function startShogun()
{
   kidsCaptured = true;
   char.avatar.completeEvent("japan_kidsCaptured");
   char6.clickClipTarget(shogunSpeakTarget);
   char6.reachedTargetFunction = function()
   {
      shogunSpeak1();
      delete this.reachedTargetFunction;
   };
   char.action("duck");
}
function shogunSpeak1()
{
   char6.sayFunction = function()
   {
      annieSpeak();
      delete this.sayFunction;
   };
   _root.manualSay(char6, "No passports, eh?");
}
function annieSpeak()
{
   _root.manualSay(char5, addLineBreaks("We must have left them at home! If you just let us go-"));
   char5.sayFunction = function()
   {
      shogunSpeak2();
      delete this.sayFunction;
   };
}
function shogunSpeak2()
{
   char6.sayFunction = function()
   {
      guardsGrabKids();
      delete this.sayFunction;
   };
   _root.manualSay(char6, addLineBreaks("Ha! I won’t fall for your lies. Time to show you what we do with foreigners without passports!"));
}
function guardsGrabKids()
{
   char7.clickClipTarget(samurai1Target);
   char8.clickClipTarget(samurai2Target);
   char7.reachedTargetFunction = function()
   {
      carryKidsAway();
      delete this.reachedTargetFunction;
   };
}
function carryKidsAway()
{
   char4.clickClipTarget(offScreenLeftTarget0);
   char5.clickClipTarget(offScreenLeftTarget2);
   char6.clickClipTarget(offScreenLeftTarget1);
   char7.clickClipTarget(offScreenLeftTarget1);
   char8.clickClipTarget(offScreenLeftTarget1);
   char6.reachedTargetFunction = function()
   {
      _root.takeClick._visible = false;
      hideShogunCaptureParty();
      delete this.reachedTargetFunction;
      char.action("stand");
   };
}
function hideShogunCaptureParty()
{
   char4._visible = false;
   char5._visible = false;
   char6._visible = false;
   char7._visible = false;
   char8._visible = false;
   delete char4.onEnterFrame;
   delete char5.onEnterFrame;
   delete char6.onEnterFrame;
   delete char7.onEnterFrame;
   delete char8.onEnterFrame;
}
function useMortar()
{
   if(Math.abs(char9._x - char._x) < 500 && Math.abs(char9._y - char._y) < 200)
   {
      char9.onPress();
      char9.interaction = "phrase";
      char9.talkyText = addLineBreaks("Great, you have mortar! Can you help us repair the bridge?");
      char9.sayFunction = startBridgeFixGame;
   }
   else
   {
      _root.manualSay(char, "There's no reason to\nuse it right here.");
   }
}
function startBridgeFixGame()
{
   _root.takeClick._visible = false;
   _root.popup("Japan/bridgeTangramGame.swf", true, true);
}
function bridgeFixed()
{
   char.avatar.completeEvent("japan_fixedBridge");
   char.avatar.deleteItem(mortarNum);
   setBridgeFixed();
   setYokozuna();
}
function setYokozuna()
{
   _root.takeClick._visible = true;
   char9.onPress();
   char9.talkyText = addLineBreaks("Thanks for your help! Now that the bridge can hold their weight, the sumo wrestlers can get to their match.");
   char9.sayFunction = function()
   {
      delete char9.sayFunction;
      startYokozuna();
   };
}
function startYokozuna()
{
   char11.checkHits = true;
   char11.canRun = true;
   char11.maxSpeed = char11.runMaxSpeed - 8;
   char11._visible = true;
   panChar = char11;
   onEnterFrame = function()
   {
      char11.targetX = -50;
      char11.targetHor = true;
      _y = Math.random() * 4 - 2;
      if(char11._x < -30)
      {
         delete onEnterFrame;
         char11._visible = false;
         delete char11.onEnterFrame;
         _y = 0;
      }
      else if(char11._x < 880 && panChar == char11)
      {
         panChar = char;
         _root.takeClick._visible = false;
      }
      else if(!scissorsShown && char11._x < char2._x + 50)
      {
         showScissors();
      }
      else if(char11._x < char2._x + 150 && char2.charState != "action")
      {
         char2.action("grief");
      }
   };
}
function showScissors()
{
   scissorsShown = true;
   setScissors();
   scissors._x = char2._x;
   scissors._y = char2._y - 50;
   scissors.vx = -4;
   scissors.vy = -25;
   scissors.onEnterFrame = function()
   {
      this._rotation += 3.5;
      this.vy += 1;
      this._x += this.vx;
      this._y += this.vy;
      if(this._y > 682 && this.vy > 0)
      {
         this._y = 682;
         delete this.onEnterFrame;
      }
   };
}
function setScissors()
{
   scissors._visible = true;
   scissors.item = bonsaiScissorNum;
   scissors.id = "hit";
   scissors.funcName = "itemHit";
}
function setBridgeFixed()
{
   bgVector.nextFrame();
   _root.makeBackground();
   char9.interaction = "phrase";
   char9.talkyText = "Thanks for your help!";
   delete char9.sayFunction;
   char10.interaction = "phrase";
   char10.talkyText = "The bridge looks great!";
}
function useBait()
{
   if(Math.abs(char3._x - char._x) < 500 && Math.abs(char3._y - char._y) < 400)
   {
      char3.onPress();
      char3.interaction = "phrase";
      char3.talkyText = addLineBreaks("Oh, you have bait! Try catching the Kappa!");
      char3.sayFunction = startKappaGame;
   }
   else
   {
      _root.manualSay(char, "There's no reason to\nuse it right here.");
   }
}
function startKappaGame()
{
   _root.takeClick._visible = false;
   _root.popup("Japan/kappaGame.swf", true, true);
}
function kappaCaught()
{
   char.avatar.completeEvent("japan_caughtKappa");
   char.avatar.deleteItem(rottenFishNum);
   setCaughtKappa();
   char3.onPress();
}
function setCaughtKappa()
{
   char3.interaction = "phrase";
   char3.talkyText = addLineBreaks("Wow! No one will believe I caught the kappa!");
   if(!char.avatar.checkEvent("japan_ninjaTrained"))
   {
      char3.sayFunction = function()
      {
         _root.manualSay(char, "Hmm... don't I usually\nget something in return\nfor these good deeds?");
      };
   }
}
function addLineBreaks(str)
{
   var _loc2_ = str.split(" ");
   var _loc5_ = 20;
   var _loc3_ = 0;
   var _loc4_ = "";
   for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
   {
      if(_loc3_ + _loc2_[_loc1_].length + 1 > _loc5_)
      {
         _loc4_ += "\n";
         _loc3_ = 0;
      }
      _loc4_ += _loc2_[_loc1_] + " ";
      _loc3_ += _loc2_[_loc1_].length + 1;
   }
   return _loc4_;
}
function checkNonMemberBlock()
{
   function clearNonMemberBlock()
   {
      delete nonMemberBlockClip.onEnterFrame;
   }
   if(!_root.isActiveMember())
   {
      if(char.avatar.checkEvent("japan_kidsCaptured"))
      {
         createEmptyMovieClip("nonMemberBlockClip", getNextHighestDepth());
         nonMemberBlockClip._x = 3550;
         nonMemberBlockClip._y = 984;
         nonMemberBlockClip.onEnterFrame = function()
         {
            if(char._x < this._x - 10)
            {
               _root.takeClick._visible = true;
               char.mouseFollow = false;
               char.clickClipTarget(this);
            }
         };
         nonMemberBlockClip.targetFunction = function()
         {
            _root.takeClick._visible = false;
            _root.popup("Japan/nonMemberBlock.swf", true);
         };
      }
      else
      {
         clearNonMemberBlock();
      }
   }
}
baseGround = 1950;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Great Bridge";
roomNo = 448;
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
passportNum = 317;
medalNum = 1019;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(11);
