function init()
{
   planeHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("exit3D");
      _root.pointer.labelFld.text = "FLY";
   };
   planeHit.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   planeHit.targetFunction = function()
   {
      _root.popup("nabootimap.swf", false);
   };
   if(char.avatar.checkItem(78) || char.avatar.checkItem(83))
   {
      item78._visible = false;
      item78.id = null;
   }
   opuntia._visible = false;
   if(char.avatar.checkEvent("movedTortoise"))
   {
      removeTortoise();
   }
   else
   {
      tortoise.onRollOver = _root.useArrow;
      tortoise.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      tortoise.targetFunction = function()
      {
         char._xscale = char.charScale;
         _root.manualSay(char, "Hello? Anybody in there?");
         tortoise.accel = 0;
         tortoise.speed = 5;
         tortoise.onEnterFrame = function()
         {
            this.accel = -this._rotation / 4;
            this.speed += this.accel;
            this.speed *= 0.9;
            this._rotation += this.speed;
         };
      };
   }
   if(char.avatar.checkEvent("dugStatue"))
   {
      hole.nextFrame();
      delete hole.onRollOver;
      delete hole.onRelease;
   }
   if(char.avatar.checkItem(87))
   {
      char2.q3 = "<FONT COLOR='#015201'>I found the Fingo!</FONT>";
      char2.a3 = "At last! As promised,\nhere is your reward.";
      char2.chatFunction3 = function()
      {
         char2.sayFunction = function()
         {
            char.avatar.deleteItem(87);
            _root.pickedItem = 87;
            _root.giveTarget = char2;
            _root.popup("givecard.swf");
            char2.giveFunction = function()
            {
               char.avatar.getItem(74);
               _root.pickedItem = 74;
               _root.popup("getcard.swf");
               getFunction = function()
               {
                  _root.takeClick._visible = true;
                  getFunction = null;
                  _root.manualSay(char2, "Now we are at peace.");
                  char2.sayFunction = function()
                  {
                     _root.takeClick._visible = false;
                     burySpirits();
                  };
               };
            };
            char2.interaction = char3.interaction = "phrase";
            char2.sayFunction = null;
         };
         char2.chatFunction3 = null;
      };
   }
   var _loc3_ = new flash.filters.GlowFilter(10274524, 1, 10, 10, 2, 1);
   char2.filters = [_loc3_];
   char2._alpha = 40;
   char3.filters = [_loc3_];
   char3._alpha = 40;
   if(!char.avatar.checkEvent("dugStatue") || char.avatar.checkItem(74) || char.avatar.checkItem(1007))
   {
      char2._visible = false;
      char3._visible = false;
   }
}
function removeTortoise()
{
   opuntia._visible = false;
   tortoise._visible = false;
   panChar = char;
   _root.takeClick._visible = false;
   hole.onRollOver = _root.useArrow;
   hole.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   hole.targetFunction = function()
   {
      _root.manualSay(char, "It looks like something\nwas buried here.");
   };
}
function dropOpuntia()
{
   char.avatar.deleteItem(86);
   _root.takeClick._visible = true;
   char.clickClipTarget(opuntia);
   opuntia.targetFunction = function()
   {
      char._xscale = -char.charScale;
      char.action("place");
   };
}
function placeFunction()
{
   opuntia._visible = true;
   opuntia.wait = 0;
   opuntia.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait > 30)
      {
         delete this.onEnterFrame;
         _root.manualSay(char, "Come and get it!");
         char.sayFunction = function()
         {
            char.sayFunction = null;
            panChar = hole;
            tortoise.play();
            delete tortoise.onRollOver;
            delete tortoise.onRelease;
            delete tortoise.onEnterFrame;
            tortoise._rotation = 0;
            char.avatar.completeEvent("movedTortoise");
            char.clickClipTarget(walkAway);
         };
      }
   };
}
function digHole()
{
   if(!char.avatar.checkEvent("movedTortoise"))
   {
      _root.manualSay(char, "I see some loose soil\nunder that tortoise,\nbut he's in the way.");
   }
   else if(char.avatar.checkEvent("dugStatue"))
   {
      _root.manualSay(char, "I've done enough digging.");
   }
   else
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(hole);
      hole.targetFunction = function()
      {
         char._xscale = -char.charScale;
         char.action("shovel");
      };
   }
}
function finishShovel()
{
   hole.nextFrame();
   char.avatar.completeEvent("dugStatue");
   delete hole.onRollOver;
   delete hole.onRelease;
   char.avatar.getItem(82);
   _root.pickedItem = 82;
   _root.popup("getcard.swf");
   getFunction = function()
   {
      raiseSpirits();
   };
}
function raiseSpirits()
{
   char2._alpha = char3._alpha = 0;
   char2._visible = char3._visible = true;
   hole.onEnterFrame = function()
   {
      if(char2._alpha < 40)
      {
         char2._alpha = char3._alpha += 1;
      }
      else
      {
         delete this.onEnterFrame;
         _root.takeClick._visible = false;
         _root.manualSay(char2, "Who has awoken us?");
      }
   };
}
function burySpirits()
{
   hole.onEnterFrame = function()
   {
      if(char2._alpha > 0)
      {
         char2._alpha = char3._alpha -= 1;
      }
      else
      {
         delete this.onEnterFrame;
         char2._visible = char3._visible = false;
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6373409, 2891798, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "open", 14, 1, "africanMask", "bald", "bare", "africanGuy1", 1, "africanSpear", "africanGuy1", 1);
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 7821111, 2891798, "squint", 18, "africanPaint2", 1, "africanLady2", "africanLady2", "africanLady2", 1, 1, "africanLady2", 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 774;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2770;
upLimit = 0;
downLimit = 838;
roomName = "Kaya Forest";
roomNo = 111;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 3;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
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
