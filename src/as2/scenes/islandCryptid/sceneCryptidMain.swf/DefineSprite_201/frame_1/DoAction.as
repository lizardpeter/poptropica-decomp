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
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite", 1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function init()
{
   _root.checkNPCFriend(char9);
   setKiteHolder();
   startPinWheels();
   if(char.avatar.checkItem(medallionNum))
   {
      setWonIsland();
   }
   else if(char.avatar.checkEvent("cryptid_metMews"))
   {
      setMetMews();
   }
   else
   {
      setStart();
   }
   if(char.avatar.checkItem(flyerNum))
   {
      setGotFlyer();
   }
}
function init2()
{
}
function setWonIsland()
{
   Townie1.talkyText = "Great work!";
   Townie2.talkyText = "You're amazing!";
   Townie3.talkyText = "I can't believe you\nfound all the cryptids!";
   Townie4.talkyText = "I can't believe you\ndidn't take the money!";
   Townie5.talkyText = "You're so brave!";
   Townie6.talkyText = "You're a super star!";
   Townie7.talkyText = "Who needs a million\nbucks anyway?";
   Townie8.talkyText = "You did it!";
}
function setMetMews()
{
   Townie1.talkyText = "There's no way I'm going\ncryptid hunting now.";
   Townie2.talkyText = "I wouldn't mess with\nGretchen Grimlock, not even\nfor a million dollars!";
   Townie3.talkyText = "You should go back to\nwhere you came from, kid.\nGretchen Grimlock's targeting all\nof the cryptid hunters.";
   Townie4.talkyText = "My cousin said that Gretchen Grimlock\npunctured his balloon!";
   Townie5.talkyText = "Too bad there's nobody brave\nenough to stand up to her.";
   Townie6.talkyText = "I think I'll stay\nhere, while it's safe.";
   Townie7.talkyText = "Who needs a million\nbucks anyway?";
   Townie8.talkyText = "The race is off!";
}
function setStart()
{
   Townie1.talkyText = "I can't believe\nMews is giving away\na million bucks!";
   Townie2.talkyText = "That million is\ngoing to be mine!";
   Townie3.talkyText = "Have you seen this flyer?";
   Townie3.sayFunction = function()
   {
      _root.takeClick._visible = false;
      setGotFlyer();
      _root.pickedItem = flyerNum;
      char.avatar.getItem(flyerNum);
      _root.popup("getcard.swf");
   };
   Townie4.talkyText = "Mews is kind of a hermit.\nHe likes to keep to himself.";
   Townie5.talkyText = "I heard that Mews never leaves\nthat creepy mansion of his\non the Eastern Shore.";
   Townie6.talkyText = "I can't wait to start searching\nfor cryptids. There's got to be\na way off of this island!";
   Townie7.talkyText = "I'm going to find some\nway to fly out of here.";
   Townie8.talkyText = "The race is on!";
   onEnterFrame = function()
   {
      if(char._x > Townie3._x)
      {
         delete onEnterFrame;
         _root.takeClick._visible = true;
         Townie3.onPress();
      }
   };
}
function setGotFlyer()
{
   delete onEnterFrame;
   delete Townie3.sayFunction;
   Townie3.interaction = "chat";
   Townie3.q1 = "";
   Townie3.q2 = "Who is Harold Mews?";
   Townie3.a2 = "Mews is an eccentric billionaire.\nHe lives here on the island.";
   Townie3.q3 = "What exactly is a cryptid,\nand what would be considered\n''irrefutable'' proof?";
   Townie3.a3 = "Sorry, can't help you there.";
}
function startPinWheels()
{
   for(i = 1; i <= 4; i++)
   {
      pinWheel = this["pinWheel" + i];
      pinWheel.vel = 0;
      pinWheel.damp = 0.95;
      pinWheel._rotation = Math.random() * 360;
      wind = 1;
      pinWheel.onEnterFrame = movePinWheel;
   }
   createEmptyMovieClip("pinWheelWind", getNextHighestDepth());
   pinWheelWind.onEnterFrame = function()
   {
      if(Math.random() * 60 < 1)
      {
         wind = Math.random();
      }
   };
}
function movePinWheel()
{
   this.vel -= wind;
   this.vel *= this.damp;
   this._rotation += this.vel;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   Townie1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16441545, 4470824, "squint", "youngSherpa", "sideburns2", "nateG", "nateG", "nateG", "rowBoatMan", 1, 1, 1, 1);
   Townie2.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16441540, 7489066, "squint", "Tyson", "tyson", "tyson", "Tyson", "townie2", "Birthday_3", 1, 1, 1, "1)");
   Townie3.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16441540, 7489066, "squint", "townie3", "townie3", 1, "bald", "townie3", "sponsorFarmKid", 1, "pSoccerball", 1, 1);
   Townie4.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, 16106580, "squint", "athena", "townie4", 1, "sponsorCityGirl", "townie4", "sponsorMargo", 1, 1, 1, "1)");
   Townie5.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, 0, "squint", "sponsorKoiFish", "pSingerGuy1", 6, "sponsorFarmGirl", "sponsorPercyMedusa", "sponsorMH_skirt6", 1, 1, 1, 1);
   Townie6.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 0, "squint", 1, 1, "sponsorCWMB4", "sponsor_POK-Tarantula", "bartenderPub", "butler", 1, 1, 1, 1);
   Townie7.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 16639670, 16777215, "squint", "sponsorTSBRalien", "oldSherpa", 1, "lawyer", "sponsorFarmBoy", "sponsor_MrHan", 1, "sponsorNannyMcPhee", 1, 1);
   Townie8.createNPC(100, 100, 0, 0, "specific", 0, "undefined", 16639670, 15162414, "squint", "pAngelF", "townie8", 1, "sponsorWM1", "sponsorFarmKid", "TowerPrep_Girls", 1, 1, 1, 1);
   _root.blankNPC(char9);
   for(i = 1; i <= 8; i++)
   {
      curChar = this["Townie" + i];
      curChar.avatar.nextFrame();
      curChar.interaction = "phrase";
   }
   _root.nextFrame();
}
baseGround = 1080;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Main Street";
roomNo = 361;
hasItems = false;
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
Townie1 = char3;
Townie2 = char4;
Townie3 = char5;
Townie4 = char6;
Townie5 = char8;
Townie6 = char2;
Townie7 = char7;
Townie8 = char1;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(9);
