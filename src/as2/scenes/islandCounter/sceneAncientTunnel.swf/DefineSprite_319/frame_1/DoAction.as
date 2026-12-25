function init()
{
   if(char.avatar.checkEvent("cf_turnedNight") && !char.avatar.checkEvent("cf_turnedDay"))
   {
      char1._visible = false;
      setNight();
   }
   else if(char.avatar.checkEvent("cf_completedTunnelTour"))
   {
      char1._visible = false;
   }
   else
   {
      startTourGuide();
   }
   if(char.avatar.checkEvent("cf_openedVault"))
   {
      openVault();
   }
}
function init2()
{
}
function startTourGuide()
{
   char1.interaction = "phrase";
   char1.followPlayer(char);
   char1._x = char._x;
   char1._y = char1.ground = char._y;
   char1.jumping = true;
   char1.targetFunction = function()
   {
      char1.talkyText = phraseArray[phraseNum];
      phraseNum++;
      if(phraseNum >= phraseArray.length)
      {
         phraseNum = 0;
      }
   };
   exitCover.onRollOver = exitClick.onRollOver;
   exitCover.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   exitCover.targetFunction = function()
   {
      if(char1._x > exitPosRef._x && char1._y < exitPosRef._y)
      {
         char1._x = exitPosRef._x;
         char1._y = char1.ground = baseGround;
      }
      delete char1.targetFunction;
      char1.talkyText = "Well, that wraps up\nthe tour. <font color='#777777'>Merci</font>.\nI hope you had fun.";
      char1.onPress();
      _root.takeClick._visible = true;
      char.avatar.completeEvent("cf_completedTunnelTour");
      char1.sayFunction = function()
      {
         delete this.sayFunction;
         char.exitRoom(exitClick);
      };
   };
   fallHit.onEnterFrame = function()
   {
      if(char.vSpeed > 0 && this.hitTest(char))
      {
         char._xscale = char.charScale;
      }
   };
}
function setNight()
{
   entranceClick.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   entranceClick.targetFunction = function()
   {
      _root.manualSay(char, "It seems the entrance\nis locked at night.");
   };
}
function openVault()
{
   if(!char.avatar.checkEvent("cf_openedVault"))
   {
      char.avatar.completeEvent("cf_openedVault");
   }
   vaultExit._visible = true;
   vaultCeiling.id = null;
   vaultDoor.speed = 0;
   vaultDoor.onEnterFrame = function()
   {
      this.speed += 1;
      if(this._rotation < 90)
      {
         this._rotation += this.speed;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   delete vaultDoor.onRollOver;
   delete vaultDoor.onRelease;
}
function setVault()
{
   vaultDoor.onRollOver = _root.useArrow;
   vaultDoor.onRelease = function()
   {
      char.clickClipTarget(vaultExit);
   };
   vaultExit.targetFunction = function()
   {
      char._xscale = char.charScale;
      _root.popup("counter/gargoyle.swf", true);
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 0, null, 9790261, 2693906, "open", 18, "tourGuide", 1, "tourGuide", "tourGuide", "tourGuide", 1, 1, "tourGuide", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1340;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Ancient Tunnel";
roomNo = 214;
hasItems = false;
vaultExit._visible = false;
phrase1 = "These tunnels are over 200\nyears old. They run directly\nunderneath the city's famous\nMuseum Fantastique.";
phrase2 = "The Museum Fantastique houses\nimportant works of art by\nmasters like Leonardo da Vinci.";
phrase3 = "Leonardo da Vinci was a\nRenaissance man - he excelled\nas a scientist, inventory,\npainter, sculptor, and more!";
phraseArray = [phrase1, phrase2, phrase3];
phraseNum = 0;
setVault();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
