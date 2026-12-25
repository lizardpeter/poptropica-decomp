function init()
{
   if(!char.avatar.checkEvent("cf_openedCottage"))
   {
      lockCottageDoor();
   }
   if(char.avatar.checkEvent("cf_gaveBalloon"))
   {
      char1._visible = false;
      char2._visible = false;
   }
   else
   {
      setBalloonChar();
   }
}
function init2()
{
   char2Balloon.shape.gotoAndStop(1);
}
function lockCottageDoor()
{
   cottageDoor.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   cottageDoor.targetFunction = function()
   {
      _root.manualSay(char, "The door is locked.");
   };
}
function useKey()
{
   cottageDoor.onRelease();
   cottageDoor.targetFunction = function()
   {
      _root.takeClick._visible = true;
      char.avatar.completeEvent("cf_openedCottage");
      _root.manualSay(char, "The key fits!");
      char.sayFunction = function()
      {
         delete this.sayFunction;
         char.exitRoom(cottageDoor);
      };
   };
}
function setBalloonChar()
{
   onEnterFrame = function()
   {
      if(Math.random() * 30 < 1)
      {
         char1.action("cry");
      }
   };
   char1.interaction = "none";
   char2.interaction = "phrase";
   char2.talkyText = "<font color='#777777'>Mon fils veut\nun Ballon vert!</font>";
   char2.showCounterBalloon();
   char1.interaction = "statement";
   char1.targetFunction = function()
   {
      if(char.avatar.FunBrain_so.data.counterBalloonFrame == 3)
      {
         char.talkyText = "Here you go\nkid, enjoy!";
         char.sayFunction = function()
         {
            delete this.sayFunction;
            giveBalloon();
         };
      }
      else if(char.avatar.FunBrain_so.data.counterBalloonFrame)
      {
         char.talkyText = "Would you like\nthis balloon?";
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char2, char2.talkyText);
         };
      }
      else
      {
         char.talkyText = "What's the matter?";
         char.sayFunction = function()
         {
            delete this.sayFunction;
            _root.manualSay(char2, char2.talkyText);
         };
      }
   };
}
function giveBalloon()
{
   _root.takeClick._visible = true;
   delete onEnterFrame;
   char.hideBalloon();
   char1.showCounterBalloon();
   char1.action("falling");
   char1.vy = 0;
   char1.vx = 0;
   panChar = char1;
   char1.onEnterFrame = function()
   {
      if(this.vy > -7)
      {
         this.vy -= 0.1;
      }
      if(this.vx > -3)
      {
         this.vx -= 0.01;
      }
      this.vSpeed = vy;
      this.speed = vx;
      this._x += this.vx;
      this._y += this.vy;
      if(this._y < 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
         panChar = char;
         _root.manualSay(char, "Uh oh, that\ncan't be good...");
         _root.takeClick._visible = false;
         delete char.avatar.FunBrain_so.data.counterBalloonFrame;
         char.avatar.completeEvent("cf_gaveBalloon");
         char2.targetX = -200;
         char2.targetHor = true;
         char2.maxSpeed = 20;
         delete char2.onRollOver;
         delete char2.onPress;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16506827, 5652511, "open", 14, 1, 1, 7, "skater", 2, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16639670, 16106580, "open", 10, 1, 1, 32, "momChar1", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1120;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Cottage Exterior";
roomNo = 216;
hasItems = false;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(2);
