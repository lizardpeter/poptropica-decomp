function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 15455166, 10066329, "open", 14, "SRboomer", 1, "SRboomer", "Glighthouse", "eiffel", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char1._xscale = -100;
   loadSharedContent();
}
function init()
{
   _root.convertToBitmap(steamShip2.ship, true);
   _root.convertToBitmap(steamShip.ship, true);
   _root.convertToBitmap(battleShip.ship, true);
   _root.convertToBitmap(vikingShip.ship, true);
   _root.convertToBitmap(vikingShip.shields, true);
   _root.convertToBitmap(monitors.box, true);
   _root.convertToBitmap(toggles1.box, true);
   _root.convertToBitmap(toggles2.box, true);
   _root.convertToBitmap(toggles3.box, true);
   _root.convertToBitmap(doorControl.box, true);
   sharedContent.makeWater(1150, water);
   if(!char.avatar.checkEvent("shipwreck_captEmergency"))
   {
      captHit.onEnterFrame = function()
      {
         if(this.hitTest(_root.camera.scene.char))
         {
            char.clickClipTarget(cHit);
            _root.takeClick._visible = true;
            panChar = char1;
            _root.manualSay(char1, "Are there any survivors?");
            char1.sayFunction = function()
            {
               _root.manualSay(char1, "Any survivors on board,\nplease press your emergency call button!");
               char1.sayFunction = function()
               {
                  _root.char.avatar.completeEvent("shipwreck_captEmergency");
                  _root.takeClick._visible = false;
                  char1._xscale = 100;
                  panChar = char;
                  delete char1.sayFunction;
               };
            };
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      char1._xscale = 100;
   }
   char1.interaction = "chat";
   char1.q1 = "What's happened here?";
   char1.a1 = "'Twas the wicked white whale!\nI had him in my sights,\nand then he turned and rammed us!";
   char1.q2 = "A whale did this to the ship?";
   char1.a2 = "Arr, my mortal enemy.\nBeen hunting him for years.\nLooks like he finally got me.";
   char1.q3 = "You need to get off the ship!";
   char1.a3 = "Don't you know the captain\nalways goes down with the ship?";
   char1.chatFunction3 = function()
   {
      function SaveThem()
      {
         if(!doorActivated)
         {
            _root.manualSay(char1, "Go and rescue them!\nI have turned on the emergency door controls.\nOpen the doors by turning that knob.");
            _root.char.avatar.completeEvent("shipwreck_talkedToCaptain");
            ActivateDoorControl();
            doorActivated = true;
         }
         else if(char.avatar.checkEvent("shipwreck_doorsOpened"))
         {
            _root.manualSay(char1, "What are you waiting for?\nGo and rescue the passengers!");
         }
         else
         {
            _root.manualSay(char1, "Go and rescue them!\nI have turned on the emergency door controls.\nOpen the doors by turning that knob.");
         }
      }
      _root.manualSay(char1, "Most of my passengers escaped,\nbut others are left on board.");
      delete char1.sayFunction;
      _global.setTimeout(Delegate.create(this, SaveThem), 5200);
   };
   steamShip2.onRollOver = function()
   {
      _root.useArrow();
   };
   steamShip2.onPress = function()
   {
      steamShip2.play();
   };
   steamShip.onRollOver = function()
   {
      _root.useArrow();
   };
   steamShip.onPress = function()
   {
      steamShip.play();
   };
   battleShip.onRollOver = function()
   {
      _root.useArrow();
   };
   battleShip.onPress = function()
   {
      battleShip.play();
   };
   vikingShip.onRollOver = function()
   {
      _root.useArrow();
   };
   vikingShip.onPress = function()
   {
      vikingShip.oars.play();
   };
   bobble.onRollOver = function()
   {
      _root.useArrow();
   };
   bobble.onPress = function()
   {
      bobble.play();
   };
   toggles.onRollOver = function()
   {
      _root.useArrow();
   };
   toggles.onPress = function()
   {
      toggles.Toggle();
   };
   toggles2.onRollOver = function()
   {
      _root.useArrow();
   };
   toggles2.onPress = function()
   {
      toggles2.Toggle();
   };
   toggles3.onRollOver = function()
   {
      _root.useArrow();
   };
   toggles3.onPress = function()
   {
      toggles3.Toggle();
   };
}
function init2()
{
   jet2.FireJet();
   if(char.avatar.checkEvent("shipwreck_doorsOpened"))
   {
      doorActivated = true;
      doorControl.control.light._alpha = 100;
      doorControl.control.gotoAndStop(50);
   }
   else if(char.avatar.checkEvent("shipwreck_talkedToCaptain"))
   {
      doorActivated = true;
      ActivateDoorControl();
   }
}
function ActivateDoorControl()
{
   doorControl.control.light._alpha = 100;
   doorControl.onRollOver = function()
   {
      _root.useArrow();
   };
   doorControl.onPress = function()
   {
      char.clickClipTarget(dcHit);
      char.reachedTargetFunction = function()
      {
         delete char.reachedTargetFunction;
         doorControl.control.play();
      };
   };
}
function OpenDoors()
{
   delete doorControl.onRollOver;
   delete doorControl.onPress;
   if(!char.avatar.checkEvent("shipwreck_doorsOpened"))
   {
      _root.manualSay(char, "Emergency doors on lower\ndecks are now open.");
      _root.char.avatar.completeEvent("shipwreck_doorsOpened");
   }
}
function ShutterShip()
{
   if(!shuttered)
   {
      _root.takeClick._visible = true;
      FullScreen.shake(true, _root.camera.scene, [-10, 10], 0.05, false);
      bobble.play();
      if(!jetsFiring)
      {
         jet.FireJet();
      }
      _global.setTimeout(Delegate.create(this, StopShake), 800);
      _global.setTimeout(Delegate.create(this, StopJet), 1400);
   }
}
function StopJet()
{
   jet.StopJet();
}
function StopShake()
{
   panChar = char1;
   _root.manualSay(char1, "Careful!\nWe're in enough trouble as it is!");
   char1.sayFunction = function()
   {
      panChar = char;
      delete char1.sayFunction;
      _root.takeClick._visible = false;
   };
   FullScreen.shake(false, _root.camera.scene);
}
baseGround = 1250;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bridge Stage 1";
roomNo = 577;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
var toggled = 0;
var shuttered = false;
var jetsFiring = false;
var doorActivated = false;
