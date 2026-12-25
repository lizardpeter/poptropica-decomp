function setOverlay()
{
   createEmptyMovieClip("overlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf", overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy, dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function init()
{
   usedCamera = char.avatar.checkEvent("cryptid_usedCamera");
   if(char.avatar.checkEvent("cryptid_beatMonk") == true)
   {
      char3.talkyText = "Back again? Good luck, seeker.";
      if(usedCamera == false)
      {
         this.onEnterFrame = spotFootprint;
      }
   }
   else
   {
      setGameChat();
      this.onEnterFrame = stopAtMonk;
   }
   if(char.avatar.checkEvent("cryptid_didClimb") == false)
   {
      char.avatar.completeEvent("cryptid_didClimb");
   }
}
function init2()
{
   templeExit.desc = ["TempleInterior", 472, 524];
   templeExit.angle = 360;
   templeExit.scale = 100;
   templeExit.labelText = "ENTER";
   mtnExit.desc = ["HimalayaCamp", 878, 315];
   mtnExit.angle = -90;
   mtnExit.scale = 100;
   mtnExit.labelText = "GO DOWN";
   yetiPrint.onRollOver = _root.useArrow;
   yetiPrint.targetFunction = arriveAtPrint;
   yetiPrint.onPress = function()
   {
      char.clickClipTarget(yetiPrint);
   };
}
function setGameChat()
{
   delete char3.sayFunction;
   char3.interaction = "chat";
   char3.q1 = "";
   char3.q2 = "Please, I'm trying to\nfind proof of the yeti's\nexistence.";
   char3.a2 = "Ah! A seeker. I may\nbe able to help you.";
   char3.q3 = "Really? what do I need\nto do?";
   char3.a3 = "First you must beat me\nat a little game";
   char3.chatFunction3 = startGame;
}
function startGame()
{
   char3.sayFunction = function()
   {
      delete this.sayFunction;
      _root.popup("Cryptid/boardGame.swf", true, true);
   };
}
function doGameLose()
{
   _root.popupClose.btnClose.onRelease();
   _root.takeClick._visible = true;
   char3.sayFunction = redoGame;
   _root.manualSay(char3, "I am sorry, traveler, but\nI can't give you the clue.\nWould you like to try again?");
}
function redoGame()
{
   _root.takeClick._visible = false;
   delete char3.sayFunction;
   char3.interaction = "chat";
   char3.q1 = "";
   char3.q2 = "No Thanks.";
   char3.a2 = "Come back if you wish\nto challenege me.";
   char3.q3 = "Sure.";
   char3.a3 = "Good luck.";
   char3.chatFunction2 = setGameChat;
   char3.chatFunction3 = startGame;
   char3.onPress();
}
function doGameWin()
{
   _root.popupClose.btnClose.onRelease();
   char3.avatar.completeEvent("cryptid_beatMonk");
   _root.manualSay(char3, "Well done! You may pass\nand find what you seek.");
   char3.interaction = "phrase";
   char3.talkyText = "Back again? Good luck, seeker.";
   this.onEnterFrame = spotFootprint;
}
function useCamera()
{
   if(usedCamera == true)
   {
      _root.manualSay(char, "I don't think I need any more\npictures from this place.");
   }
   else if(Math.abs(char._y - printPlatform._y) > 80 || Math.abs(char._x - printPlatform._x) > 300)
   {
      _root.manualSay(char, "I should save my film for\nphotographic evidence.");
   }
   else
   {
      _root.takeClick._visible = true;
      yetiPrint.targetFunction = startPhoto;
      char.clickClipTarget(yetiPrint);
   }
}
function startPhoto()
{
   yetiPrint.targetFunction = arriveAtPrint;
   char.action("takephoto");
}
function arriveAtPrint()
{
   if(usedCamera == false)
   {
      if(char.avatar.checkItem(cameraNum) == true)
      {
         _root.manualSay(char, "Wow, this looks like a\nYeti footprint! I better take a\npicture and show it to Mews.");
      }
      else
      {
         _root.manualSay(char, "This looks like a Yeti\nfootprint. I need\nto find a camera.");
      }
   }
   else
   {
      _root.manualSay(char, "I already took a\nphoto of that.");
   }
}
function finishPhoto()
{
   _root.takeClick._visible = false;
   _root.pickedItem = trackNum;
   _root.popup("getcard.swf");
   char.avatar.getItem(trackNum);
   usedCamera = true;
   char.avatar.completeEvent("cryptid_usedCamera");
}
function spotFootprint()
{
   if(Math.abs(char._y - printPlatform._y) > 20 || Math.abs(char._x - printPlatform._x) > 150)
   {
      return;
   }
   else
   {
      delete this.onEnterFrame;
      arriveAtPrint();
   }
}
function stopAtMonk()
{
   if(char._x + 40 > char3._x && char._y - 10 < char3._y)
   {
      delete this.onEnterFrame;
      _root.onMouseUp();
      _root.takeClick._visible = true;
      charStand.targetFunction = arriveMonk;
      char.clickClipTarget(charStand);
   }
}
function arriveMonk()
{
   delete char3.targetFunction;
   char._xscale = -100;
   char3.sayFunction = resumeMonk;
   _root.manualSay(char3, "I am sorry,\nI cannot let you pass.");
}
function resumeMonk()
{
   _root.camera.scene.onEnterFrame = stopAtMonk;
   setGameChat();
   char3.onPress();
   _root.takeClick._visible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 13806194, 0, 1, 1, 1, 1, "bald", "monk", "monk", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1.Static = true;
   char1.interaction = "phrase";
   char1.talkyText = "Greetings, traveler.";
   char2.createNPC(100, 200, 0, 0, "specific", 1, null, 13806194, 0, 1, "magician", 1, 1, "bald", "monk", "monk", 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char2.Static = true;
   char2.interaction = "phrase";
   char2.talkyText = "Welcome to our monastery.";
   char3.createNPC(100, 200, 0, 0, "specific", 1, null, 13806194, 0, 1, "pFool", 1, 1, "bald", "monk", "monk", 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3.Static = true;
   char3.interaction = "phrase";
   _root.nextFrame();
}
baseGround = 2490;
gravity = 1.5;
leftLimit = 0;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = 0;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Himalaya Temple Exterior";
roomNo = 369;
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(3);
var usedCamera;
