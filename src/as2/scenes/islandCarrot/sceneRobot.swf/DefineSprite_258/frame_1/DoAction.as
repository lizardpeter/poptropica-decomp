function init()
{
   rope._visible = ropeHit._visible = ropeExit._visible = false;
   ropeHit.id = null;
   if(char.avatar.checkEvent("DestroyedRabbot"))
   {
      hideRabbot();
      delete char2.onEnterFrame;
      loader2.unloadClip(char2);
   }
   else
   {
      if(char.avatar.checkEvent("freedDrone4"))
      {
         char2.avatar.facialFrame = "rabbitCon2";
         char2.avatar.setParts();
         char2.interaction = "phrase";
         char2.talkyText = "Dr. Hare is going to use his\ngiant rabbot to mind control\nthe entire planet from space!";
      }
      else
      {
         char2.avatar.mouthFrame = "rabbitCon";
         char2.avatar.facialFrame = "rabbitCon";
         char2.avatar.setParts();
         char2.chatFunction3 = function()
         {
            char2._xscale *= -1;
            char2.sayFunction = function()
            {
               char2.sayFunction = null;
               _root.droneNum = 4;
               droneFunction = freeDrone4;
               _root.popup("rabbotears.swf", true);
            };
         };
      }
      createEmptyMovieClip("checkPos", this.getNextHighestDepth());
      checkPos.onEnterFrame = function()
      {
         if(char._x > 380)
         {
            _root.takeClick._visible = true;
            char.mouseFollow = false;
            useTargetControl = true;
            char.clickTarget(400, baseGround);
            delete this.onEnterFrame;
            char1.sayFunction = function()
            {
               char1.sayFunction = function()
               {
                  hp.velY = 0;
                  hp.onEnterFrame = function()
                  {
                     if(this.velY > -10)
                     {
                        this.velY -= 0.5;
                     }
                     this._y = mp._y += this.velY;
                     if(this._y < 1400)
                     {
                        delete this.onEnterFrame;
                        delete char1.onEnterFrame;
                        loader1.unloadClip(char1);
                        this._visible = mp._visible = false;
                        mp.id = null;
                        _root.takeClick._visible = false;
                     }
                  };
                  char1.sayFunction = null;
               };
               _root.showSay(char1, "I'll be waiting in\nthe cockpit. Now move it!");
            };
            _root.showSay(char1, "Why are you standing around!?\nGet to the computer and\nstart the launch sequence!");
         }
      };
   }
}
function bitmapBackground()
{
   _root.makeBackground();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 4860951, "squint", "drHare", 1, "drHare", 31, "drHare", 1, "drHare", 1, 1, "drHare");
   char1.avatar.nextFrame();
   char1.checkHits = true;
   char1.ground = baseGround;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 12025416, 0, "open", 5, 1, 1, 35, 22, 2, 1, 1);
   char2.avatar.nextFrame();
   char2.noBlink = true;
   char2._xscale *= -1;
   _root.nextFrame();
}
baseGround = 2092;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2298;
upLimit = 0;
downLimit = 2166;
roomName = "Factory Rabbot Room";
roomNo = 80;
hasItems = false;
bitmapBackground();
destroyRabbot = function()
{
   char.avatar.completeEvent("DestroyedRabbot");
   char.action("celebrate");
   hideRabbot();
   exitTarget.targetFunction = function()
   {
      delete char2.onEnterFrame;
      loader2.unloadClip(char2);
   };
   char2.avatar.facialFrame = 1;
   char2.avatar.setParts();
   char2.sayFunction = function()
   {
      char2.Static = char2.Static = true;
      char2.checkHits = char2.checkHits = true;
      char2.isChar = char2.isChar = true;
      char2.clickClipTarget(exitTarget);
      char2.sayFunction = null;
   };
   delete char2.onRollOver;
   delete char2.onPress;
   _root.showSay(char2, "You did it! Now let's\nget out of here!");
};
hideRabbot = function()
{
   btnComputer._visible = false;
   delete char1.onEnterFrame;
   loader1.unloadClip(char1);
   for(i = 1; i <= 19; i++)
   {
      this["r" + i]._visible = false;
      this["r" + i].id = null;
      tp1._visible = false;
      tp2._visible = false;
   }
   hp._visible = mp._visible = false;
   mp.id = null;
   bgVector.bgBorder.nextFrame();
   bgVector.bgRabbot._visible = false;
   bitmapBackground();
   rope._visible = ropeHit._visible = ropeExit._visible = true;
   ropeHit.id = "hit";
};
freeDrone4 = function()
{
   _root.takeClick._visible = false;
   char2.avatar.mouthFrame = 5;
   char2.avatar.facialFrame = "rabbitCon2";
   char2.avatar.setParts();
   char.interaction = "statement";
   char2.talkyText = "You’ve got to\nstop Dr. Hare!";
   char.engaged = false;
   char2.targetHor = true;
   char2.targetVer = true;
   char2.tracking = true;
   char2.targetPlayer = char;
   char2.sayFunction = function()
   {
      _root.hideSay(char2);
      _root.responding = true;
      _root.showSay(char2, "He's going to use his\ngiant rabbot to mind control\nthe entire planet from space!");
      char2.interaction = "phrase";
      char2.talkyText = "Dr. Hare is going to use his\ngiant rabbot to mind control\nthe entire planet from space!";
      char2.sayFunction = null;
   };
};
btnComputer.onRollOver = _root.useArrow;
btnComputer.onPress = function()
{
   if(char.avatar.checkEvent("freedDrone4"))
   {
      _root.hideSay(char2);
      _root.popup("computer.swf", true);
   }
   else
   {
      _root.hideSay(char2);
      _root.responding = true;
      _root.showSay(char2, "You are not authorized\nto use this computer.");
   }
};
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
