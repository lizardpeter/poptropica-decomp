function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGhost/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 16703704, 4470824, "casual", 5, 1, 1, "GbakerW", "Gbaker", "mtTwain", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   _root.convertToBitmap(buns.vectorArt, false);
   setDisplays();
   setLightSwing();
   if(char.avatar.checkItem(medalNum))
   {
      setWon();
   }
   else if(char.avatar.checkEvent("ghost_gotDevices"))
   {
      setGotDevices();
   }
   else if(char.avatar.checkEvent("ghost_fionaSentYou"))
   {
      setFionaSentYou();
   }
   else
   {
      setStart();
   }
}
function init2()
{
}
function setWon()
{
   char1.interaction = "phrase";
   char1.talkyText = "Thank you for helping\nFiona. You've brought\npeace to our town.";
}
function setStart()
{
   char1.interaction = "phrase";
   char1.talkyText = "I don’t know what you’ve\nheard, but all we sell\nhere are baked goods.";
}
function setFionaSentYou()
{
   char1.interaction = "phrase";
   char1.talkyText = "You again? Are you\ngoing to buy something\nthis time?";
   char1.targetFunction = function()
   {
      delete this.targetFunction;
      _root.takeClick._visible = true;
   };
   char1.sayFunction = function()
   {
      delete this.sayFunction;
      _root.takeClick._visible = false;
      char1.interaction = "chat";
      char1.onPress();
   };
   char1.q1 = "Open Sesame!";
   char1.a1 = "What in Greybeard’s ghost\nis that supposed to mean?";
   char1.q2 = "Fiona sent me.";
   char1.a2 = "Well, isn’t that something? You\nmust be serious about tracking our\ntown’s spirits. One moment, please.";
   char1.q3 = "The eagle has landed.";
   char1.a3 = "What in Greybeard’s ghost\nis that supposed to mean?";
   char1.askFunction2 = function()
   {
      _root.takeClick._visible = true;
   };
   char1.chatFunction2 = function()
   {
      panChar = displayPan;
      char1.clickClipTarget(displayTarget);
   };
   char1.reachedTargetFunction = function()
   {
      char1._xscale = -char1.charScale;
      char1.action("place");
      switchDisplays();
   };
}
function setGotDevices()
{
   char1.interaction = "phrase";
   char1.talkyText = "Good luck.";
   if(char.avatar.checkItem(bunsNum) || char.avatar.checkItem(mugShotNum))
   {
      buns._visible = false;
   }
   else
   {
      char1.talkyText = "Good luck. And before\nyou go, why not take\nsome hot cross buns?";
      buns.item = bunsNum;
      buns.id = "hit";
      buns.funcName = "itemHit";
      buns.onRollOver = _root.useArrow;
      buns.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
}
function setDisplays()
{
   _root.convertToBitmap(display1, false);
   _root.convertToBitmap(display2.vectorArt, false);
   for(i = 1; i <= 4; i++)
   {
      _root.convertToBitmap(display2["device" + i], false);
   }
   display1.setMask(displayMask);
   display2._visible = false;
   display2Hit.id = null;
   display2.startY = display2._y;
}
function switchDisplays()
{
   display1Hit1.id = null;
   display1Hit2.id = null;
   display1.wait = 0;
   display1.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 20)
      {
         this._y += 2;
      }
      if(this._y > 550)
      {
         delete this.onEnterFrame;
         this._visible = false;
         display2._y = 550;
         display2._visible = true;
         display2.setMask(displayMask);
         display2.onEnterFrame = function()
         {
            this._y += -2;
            if(this._y <= this.startY)
            {
               delete this.onEnterFrame;
               display2Hit.id = "hit";
               finishSwitchingDisplays();
            }
         };
      }
   };
}
function finishSwitchingDisplays()
{
   _root.manualSay(char1, "I present to you the ultimate\nin ghost-tracking gadgetry.\nSince you are a friend of Fiona,\nthey are yours to keep.");
   char1.sayFunction = function()
   {
      _root.manualSay(char1, "I’ll warn you, though, that\nsome are more effective than others,\ndepending on the spirit.");
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "The thermal scanner can help\nyou see the invisible.");
         char1.sayFunction = function()
         {
            display2.device1._visible = false;
            _root.pickedItem = scannerNum;
            _root.popup("getcard.swf");
            getFunction = function()
            {
               _root.manualSay(char1, "The EMF Detector will let you\nknow when a spirit is near.");
               char1.sayFunction = function()
               {
                  display2.device2._visible = false;
                  _root.pickedItem = detectorNum;
                  _root.popup("getcard.swf");
                  getFunction = function()
                  {
                     _root.manualSay(char1, "The thermometer can be left on a\nwall and will alert you if there\nis a sudden drop in temperature\ndue to a spirit passing by.");
                     char1.sayFunction = function()
                     {
                        display2.device3._visible = false;
                        _root.pickedItem = thermometerNum;
                        _root.popup("getcard.swf");
                        getFunction = function()
                        {
                           _root.manualSay(char1, "The camera can sometimes\ncapture images of spirits\ninvisible to the naked eye.");
                           char1.sayFunction = function()
                           {
                              display2.device4._visible = false;
                              _root.pickedItem = cameraNum;
                              _root.popup("getcard.swf");
                              getFunction = function()
                              {
                                 delete getFunction;
                                 finishGettingDevices();
                              };
                           };
                        };
                     };
                  };
               };
            };
         };
      };
   };
}
function finishGettingDevices()
{
   char.avatar.getItem(scannerNum);
   char.avatar.getItem(detectorNum);
   char.avatar.getItem(thermometerNum);
   char.avatar.getItem(cameraNum);
   char.avatar.completeEvent("ghost_gotDevices");
   panChar = char;
   _root.manualSay(char, "Thank you so much.\nMaybe now I can see if this\ntown is really haunted.");
   char.sayFunction = function()
   {
      delete this.sayFunction;
      panChar = char1;
      _root.manualSay(char1, "I don’t believe you’ll be\ndisappointed. And before you go, why\nnot take some hot cross buns?");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         _root.takeClick._visible = false;
         panChar = char;
         setGotDevices();
      };
   };
}
function setLightSwing()
{
   lightSwing.vr = 0;
   lightSwing.onEnterFrame = function()
   {
      this.ar = -this._rotation / 20;
      this.vr += this.ar;
      this.vr *= 0.9;
      this._rotation += this.vr;
      lightSwingHit._rotation = this._rotation;
      lightSwingHit._x = this._x + -this._rotation * 2;
      lightSwingHit.speed = -this.vr * 2;
      if(char.currentHit == lightSwingHit)
      {
         this.vr += (char._x - this._x) / 100;
      }
   };
   lightSwitch.isOn = true;
   lightSwitch.onRollOver = _root.useArrow;
   lightSwitch.onRelease = function()
   {
      if(this.isOn)
      {
         this.isOn = false;
         lightSwing.nextFrame();
         this._y += 10;
      }
      else
      {
         this.isOn = true;
         lightSwing.prevFrame();
         this._y -= 10;
      }
   };
}
baseGround = 549;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Gingerbread House";
roomNo = 548;
detectorNum = 371;
scannerNum = 372;
thermometerNum = 373;
cameraNum = 374;
torchNum = 375;
sardinesNum = 376;
pickaxeNum = 377;
bunsNum = 378;
violinNum = 379;
mugShotNum = 380;
noteNum = 381;
binocularsNum = 382;
keyNum = 384;
saltNum = 385;
moneyNum = 386;
locketNum = 387;
ringNum = 388;
scrapbookNum = 389;
pamphletNum = 390;
photoNum = 391;
medalNum = 1023;
loadSharedContent();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
