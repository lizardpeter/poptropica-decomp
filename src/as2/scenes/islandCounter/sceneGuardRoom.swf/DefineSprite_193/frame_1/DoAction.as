function init()
{
   lockGalleryDoor();
   if(char.avatar.checkEvent("cf_beatBoss"))
   {
      char1._visible = char2._visible = char3._visible = char4._visible = char5._visible = char6._visible = dog._visible = false;
   }
   else
   {
      char3.targetX = char3.maxLeft;
      onEnterFrame = doSecurity;
      char6._x = char._x;
      char6._y = char._y;
      char6.interaction = "phrase";
      char6.talkyText = "Watch out for the guards!";
   }
}
function init2()
{
}
function doSecurity()
{
   if(char3._x <= char3.maxLeft)
   {
      char3.targetX = char3.maxRight;
   }
   else if(char3._x >= char3.maxRight)
   {
      char3.targetX = char3.maxLeft;
   }
   if(char3.targetX != char3.maxRight && char3.targetX != char3.maxRight)
   {
      char3.targetX = char3.maxLeft;
   }
   char3.targetHor = true;
   for(i = 1; i <= 5; i++)
   {
      c = this["char" + i];
      dx = char._x - c._x;
      dy = char._y - c._y;
      if(dy < 10 && dy > -200 && Math.abs(dx) < 320)
      {
         if(char._x < c._x && c._xscale > 0 || char._x > c._x && c._xscale < 0)
         {
            delete onEnterFrame;
            panChar = c;
            c.targetX = c._x;
            c.targetHor = false;
            _root.manualSay(c, "Stop right there!");
            _root.takeClick._visible = true;
            c.sayFunction = function()
            {
               _root.popup("counter/lose.swf");
            };
         }
      }
   }
}
function lockGalleryDoor()
{
   galleryDoor.savedRelease = galleryDoor.onRelease;
   galleryDoor.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   galleryDoor.targetFunction = function()
   {
      _root.manualSay(char, "It's sealed shut.");
   };
   reader.onRollOver = _root.useArrow;
   reader.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   reader.targetFunction = function()
   {
      _root.manualSay(char, "It looks like\na card scanner.");
   };
}
function useCard()
{
   if(char.currentHit == topFloor)
   {
      reader.targetFunction = function()
      {
         openDoor();
      };
      reader.onRelease();
   }
   else
   {
      _root.manualSay(char, "I can see a card scanner\non the top floor!");
   }
}
function openDoor()
{
   if(!doorsOpen)
   {
      galleryDoor.onRelease = galleryDoor.savedRelease;
      doors.play();
      doorsOpen = true;
   }
   else
   {
      _root.manualSay(char, "The door is\nalready open.");
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16506823, 0, "squint", "prisoner3", "shadowScar", 1, "Sears5", "blackWidow2", "SS", 1, 1, 1, "shadyCop");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char1.interaction = "none";
   char1.avatar.meanEyes();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 13739369, 0, "squint", "scuba", "shadow1", 1, "agentGirl", "blackWidow2", "SS", 1, 1, 1, "shadyCop");
   char2.avatar.nextFrame();
   char2.interaction = "none";
   char2.avatar.meanEyes();
   char3.createNPC(440, 440, 0, 0, "specific", 1, null, 10972982, 0, "squint", 14, "sideBurns", 1, "lawyer", "blackWidow2", "SS", 1, 1, 1, "shadyCop");
   char3.avatar.nextFrame();
   char3.interaction = "none";
   char3.avatar.meanEyes();
   char2.Static = true;
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16506822, 0, "squint", 14, "goat5", 1, "agentGuy", "blackWidow2", "SS", 1, 1, 1, "shadyCop");
   char4.avatar.nextFrame();
   char4.interaction = "none";
   char4.avatar.meanEyes();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 13739369, 0, "squint", 14, "shadowScar", 1, "swaziGuy2", "blackWidow2", "SS", 1, 1, 1, "shadyCop");
   char5.avatar.nextFrame();
   char5.interaction = "none";
   char5.avatar.meanEyes();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 14267522, 3416598, "open", "shadyCop", "shadyCop", "shadyCop", 1, "shadyCop", "shadyCop", 1, 1, "shadyCop", "shadyCop");
   char6.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1650;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Black Widow's Guard Room";
roomNo = 217;
hasItems = false;
crepe._visible = false;
_root.makeBackground();
_root.loadSceneChars(6);
