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
   setStart();
   setSubBlocked();
   if(char.avatar.checkEvent("cryptid_gotRowboat"))
   {
      BoatGuide._visible = false;
      useRowboat = function()
      {
         _root.manualSay(char, "I won't need this\nticket anymore.");
      };
   }
   else if(char.avatar.checkEvent("cryptid_usedPhoto1"))
   {
      setGetBoat();
      useRowboat = function()
      {
         BoatGuide.onPress();
      };
   }
   else
   {
      setBoatBlocked();
   }
   if(char.avatar.checkItem(cameraNum))
   {
      Trucker._visible = false;
      bgVector.gotoAndStop(3);
      _root.makeBackground();
   }
   else
   {
      setTrucker();
   }
   setBooth();
   flag.onRollOver = _root.useArrow;
   flag.onPress = sayFlagStatement;
}
function init2()
{
   viewFinderButton.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(viewFinderTarget);
      viewFinderTarget.targetFunction = loadViewFinder;
   };
   viewFinderButton.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "USE";
   };
}
function loadViewFinder()
{
   _root.popup("Cryptid/viewfinder.swf", true, true);
   _root.takeClick._visible = false;
}
function closeViewFinder(itemFound)
{
   trace("CLOSE VIEWFINDER!");
   _root.takeClick._visible = true;
   _root.popupClose._visible = false;
   _root.popupBack.btnClose.onRelease();
   char3.clickClipTarget(charTalkTarget);
   var _loc3_ = function()
   {
      char3.sayFunction = function()
      {
         char.sayFunction = function()
         {
            _root.takeClick._visible = false;
            delete char.sayFunction;
         };
         _root.manualSay(char, "Hmm, maybe I'll have\nbetter luck if I\nget closer.");
         delete char3.sayFunction;
      };
      char._xscale = -char.charScale;
      _root.manualSay(char3, "I've been looking out over\nthe Loch for years and still\nhaven't found Nessie.");
   };
   _global.setTimeout(_loc3_, 500);
}
function sayFlagStatement()
{
   _root.manualSay(char, "O Flower of Scotland,\nWhen will we see\nYour like again...");
}
function useWhistle()
{
   _root.manualSay(char, "I don't think Nessie would\nbe this close to shore.");
}
function setStart()
{
   Tourist1.interaction = "phrase";
   Tourist1.talkyText = "Do you think we'll\nsee Nessie today?";
   Tourist2.interaction = "phrase";
   Tourist2.talkyText = "If Nessie shows up,\nmy camera is ready!";
   Tourist3.interaction = "phrase";
   Tourist3.talkyText = "I'm not leaving until I\nsee the Loch Ness monster!";
}
function setTrucker()
{
   Trucker.interaction = "chat";
   Trucker.q1 = "";
   Trucker.q2 = "Is everything okay?";
   Trucker.a2 = "I've been searching for Nessie\nfor days and haven't seen a\nthing. I'm ready to give up.";
   Trucker.q3 = "Can I help?";
   Trucker.a3 = "My truck is stuck.\nThe  trailer is too tall\nto fit under the bridge!\nCan you help me get it out?";
   Trucker.askFunction3 = function()
   {
      delete Trucker.askFunction3;
      tire.onRollOver = _root.useArrow;
      tire.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      tire.targetFunction = function()
      {
         _root.popup("Cryptid/tire.swf", true, true);
      };
   };
}
function deflateTire()
{
   bgVector.gotoAndStop(2);
   _root.makeBackground();
   tire._visible = false;
   _root.takeClick._visible = true;
   _root.manualSay(Trucker, "Brilliant! Thanks for your help.\nYou can use my camera if you'd like.\nI didn't get pictures of anything\nbut open water and tourists.");
   Trucker.sayFunction = function()
   {
      delete Trucker.sayFunction;
      Trucker.interaction = "phrase";
      Trucker.talkyText = "Thanks for your help.\nI should be able to\nget through now.";
      char.avatar.getItem(cameraNum);
      _root.pickedItem = cameraNum;
      _root.popup("getcard.swf");
      _root.takeClick._visible = false;
   };
   _root.popupClose.btnClose.onRelease();
}
function setBoatBlocked()
{
   BoatGuide.interaction = "phrase";
   BoatGuide.talkyText = "All of the best photos\nof Nessie have been taken\nabove the water.";
   boatExitLeft.savedTargetFunction = boatExitLeft.targetFunction;
   boatExitLeft.targetFunction = function()
   {
      if(char.avatar.gender == 0)
      {
         _root.manualSay(BoatGuide, "Where's your ticket, lass?");
      }
      else
      {
         _root.manualSay(BoatGuide, "Where's your ticket, lad?");
      }
   };
}
function usePhoto()
{
   if(BoatGuide._visible && Math.abs(char._x - BoatGuide._x) < 600)
   {
      BoatGuide.onPress();
   }
   else
   {
      _root.manualSay(char, "There's no reason\nto use it here.");
   }
}
function setGetBoat()
{
   boatExitLeft._visible = false;
   BoatGuide.interaction = "phrase";
   BoatGuide.talkyText = "Back for another ride?";
   BoatGuide.targetFunction = function()
   {
      _root.takeClick._visible = true;
   };
   BoatGuide.sayFunction = function()
   {
      _root.manualSay(char, "No way. You tricked me.\nYou led me to a bunch\nof old truck tires!");
      char.sayFunction = function()
      {
         _root.manualSay(BoatGuide, "I didn't mean any harm! Just\ntrying to earn a shilling.");
         BoatGuide.sayFunction = function()
         {
            _root.manualSay(char, "Tricking tourists isn't nice.\nI wonder what the local police\nwould have to say about this?");
            char.sayFunction = function()
            {
               _root.manualSay(BoatGuide, "No need for that.\nI'm taking a vacation!");
               BoatGuide.sayFunction = function()
               {
                  delete BoatGuide.sayFunction;
                  delete char.sayFunction;
                  delete BoatGuide.onPress;
                  BoatGuide.canRun = true;
                  BoatGuide.clickClipTarget(escapeHit);
                  BoatGuide.reachedTargetFunction = function()
                  {
                     BoatGuide._visible = false;
                  };
                  boatExitLeft._visible = true;
                  char.avatar.completeEvent("cryptid_gotRowboat");
                  _root.takeClick._visible = false;
               };
            };
         };
      };
   };
}
function setSubBlocked()
{
   SubGuide.interaction = "phrase";
   SubGuide.talkyText = "The only way to find\nNessie is to search in\nthe deep, deep water.";
   subExit.targetFunction = function()
   {
      _root.manualSay(SubGuide, "You need a\nticket to ride!");
   };
}
function setBooth()
{
   booth.onRollOver = _root.useArrow;
   booth.onRelease = function()
   {
      _root.manualSay(char, "There's no one here.\nI think the guides are\ndown on the dock.");
   };
}
function useRowboat()
{
   if(BoatGuide._visible && Math.abs(char._x - BoatGuide._x) < 600)
   {
      _root.takeClick._visible = true;
      _root.hideSay(BoatGuide);
      BoatGuide.onPress();
      BoatGuide.interaction = "statement";
      char.talkyText = "Here's my ticket.\nCan I take a ride\non your boat now?";
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(BoatGuide, "Aye, all aboard!");
         boatExitLeft.targetFunction = boatExitLeft.savedTargetFunction;
         BoatGuide.sayFunction = function()
         {
            char.clickClipTarget(boatExitLeft);
         };
      };
   }
   else
   {
      _root.manualSay(char, "The rowboat's at\nthe end of the dock.");
   }
}
function useSubmarine()
{
   if(Math.abs(char._x - SubGuide._x) < 600)
   {
      _root.takeClick._visible = true;
      _root.hideSay(SubGuide);
      SubGuide.onPress();
      SubGuide.interaction = "statement";
      char.talkyText = "Here's my ticket. I'd like\na submarine tour, please.";
      char.sayFunction = function()
      {
         delete this.sayFunction;
         _root.manualSay(SubGuide, "Right this way!");
         SubGuide.sayFunction = function()
         {
            char.exitRoom(subExit);
         };
      };
   }
   else
   {
      _root.manualSay(char, "The submarine's next\nto the dock.");
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   Trucker = char1;
   char1.createNPC(0, 0, 0, 0, "specific", 1, "null", 13806194, 13619151, "squint", "HunterGiveUp", "HunterGiveUp", "HunterGiveUp", "HunterGiveUp", "HunterGiveUp", "butler", 1, 1, "HunterGiveUp", "balloonPilate02");
   char1.avatar.nextFrame();
   Tourist1 = char2;
   char2.createNPC(100, 200, 0, 0, "specific", 1, "undefined", 16639670, 15764267, "casual", "Nessie_tourist", "freckles", "nessieTourist1", "Nessie_tourist1", "Nessie_tourist1", "Sears4", 1, "Nessie_tourist1", 1, 1);
   char2.avatar.nextFrame();
   Tourist2 = char3;
   char3.createNPC(100, 200, 0, 0, "specific", 0, "undefined", 16703704, 16777215, "squint", "shadyCop", "bags", "sponsorFizzy", "Nessie_tourist2", "Nessie_tourist2", "jefferson", 1, 1, "camera", 1);
   char3.avatar.nextFrame();
   Tourist3 = char4;
   char4.createNPC(100, 200, 0, 0, "specific", 1, "undefined", 13806194, 0, "squint", "pNerd", 1, "pNerdBoy", "pNerdBoy", "sponsor_POK-King", "bartholdi", 1, "Nessie_tourist3", 1, 1);
   char4.avatar.nextFrame();
   BoatGuide = char5;
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16506827, 14929585, "casual", 16, "rowBoatMan", "rowBoatMan", "rowBoatMan", "rowBoatMan", "rowBoatMan", 1, 1, "rowBoatMan", "rowBoatMan");
   char5.avatar.nextFrame();
   char5.checkHits = true;
   char5.ground = baseGround;
   SubGuide = char6;
   char6.createNPC(0, 100, 0, 0, "specific", 1, "undefined", 13806194, 15263976, "casual", "subGuide", "SubGuide", 1, "subGuide", "subGuide", "jefferson", 1, 1, 1, "1)");
   char6.avatar.nextFrame();
   rowboat.loadMovie("scenes/islandCryptid/assets/rowboat.swf");
}
baseGround = 2250;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Loch Castle";
roomNo = 368;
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
_root.makeForeground();
_root.loadSceneChars(6);
