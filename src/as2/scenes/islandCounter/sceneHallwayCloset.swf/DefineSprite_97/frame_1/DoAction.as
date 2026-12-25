function init()
{
   darkness.swapDepths(getNextHighestDepth());
   if(char._x < closetDoor._x)
   {
      closetTarget._x -= 70;
   }
   if(!char.avatar.checkEvent("cf_openedVault"))
   {
      vaultExit._visible = false;
   }
   if(char.avatar.checkEvent("cf_turnedDay"))
   {
      char1._visible = false;
      openClosetDoor();
   }
   else if(char.avatar.checkEvent("cf_turnedNight"))
   {
      setNight();
   }
   else
   {
      char1._visible = false;
   }
}
function init2()
{
}
function useSupplyKey()
{
   char.clickClipTarget(closetTarget);
   closetTarget.targetFunction = function()
   {
      openClosetDoor();
   };
}
function openClosetDoor()
{
   closetDoor.nextFrame();
   doorHit.id = null;
   delete closetDoor.onRollOver;
   delete closetDoor.onRelease;
   char.avatar.FunBrain_so.data.cf_replayingHallway = false;
}
function setNight()
{
   if(char.avatar.FunBrain_so.data.cf_replayingHallway)
   {
      openClosetDoor();
   }
   darkness._visible = true;
   bgVector.nextFrame();
   _root.makeBackground();
   char1.targetX = char1.maxLeft;
   onEnterFrame = doSecurity;
   securityDoor.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   securityDoor.targetFunction = function()
   {
      _root.manualSay(char, "That's not a good idea.");
   };
}
function doSecurity()
{
   if(char1._x <= char1.maxLeft)
   {
      char1.targetX = char1.maxRight;
   }
   else if(char1._x >= char1.maxRight)
   {
      char1.targetX = char1.maxLeft;
   }
   char1.targetHor = true;
   if(char._x > 780 && char._x < 1090 && char.charState != "duck" && char1._x > 780 && char1._x < 1090)
   {
      if(char._x < char1._x && char1._xscale > 0 || char._x > char1._x && char1._xscale < 0)
      {
         delete onEnterFrame;
         char1.targetX = char1._x;
         char1.targetHor = false;
         _root.manualSay(char1, "Thief! Stop right there!");
         _root.takeClick._visible = true;
         char1.sayFunction = function()
         {
            char.avatar.FunBrain_so.data.cf_replayingHallway = true;
            _root.popup("counter/lose.swf");
         };
      }
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(250, 250, 0, 0, "specific", 0, null, 13739369, 2693912, "squint", 19, 1, 1, "Sears1", "securityGuard1", "securityGuard1", 1, 1, "securityGuard1", "securityGuard1");
   char1.avatar.nextFrame();
   char1.isMasked = true;
   char1.Static = true;
   _root.nextFrame();
}
baseGround = 415;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hallway Closet";
roomNo = 211;
hasItems = false;
darkness._visible = false;
closetDoor.onRollOver = _root.useArrow;
closetDoor.onRelease = function()
{
   char.clickClipTarget(closetTarget);
};
closetTarget.targetFunction = function()
{
   _root.manualSay(char, "The supply room is locked.");
};
_root.makeBackground();
_root.loadSceneChars(1);
