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
   if(char.avatar.checkEvent("openedSphinx"))
   {
      doorHit._visible = false;
      door._visible = false;
      moonstoneHit._visible = false;
      moonstone.nextFrame();
   }
   else
   {
      doorHit.onRollOver = _root.useArrow;
      doorHit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      doorHit.targetFunction = function()
      {
         _root.manualSay(char, "It's sealed shut!");
      };
      moonstoneHit.onRollOver = _root.useArrow;
      moonstoneHit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      moonstoneHit.targetFunction = function()
      {
         if(placing)
         {
            placeMoonstone();
         }
         else
         {
            _root.manualSay(char, "It looks like something\nshould fit in this ring.");
         }
      };
   }
   if(!char.avatar.checkItem(80))
   {
      char3.sayFunction = function()
      {
         _root.takeClick._visible = false;
         char3.sayFunction = null;
         char.avatar.getItem(80);
         _root.pickedItem = 80;
         _root.popup("getcard.swf");
      };
   }
   createEmptyMovieClip("checkPos", this.getNextHighestDepth());
   char3.startX = char3._x;
   char3.startY = char3._y;
   char3.checkHits = true;
   checkPos.onEnterFrame = function()
   {
      if(char.avatar.facialFrame == "egyptDigger")
      {
         char3.interaction = "phrase";
         char2.interaction = "phrase";
         char4.talkyText = "Get back to work!";
         char3.id = null;
         char3.targetX = char3.startX;
         char3.targetY = char3.startY;
         char3.targetVer = true;
         if(char._x > char3._x && !char.avatar.checkItem(80))
         {
            char3._xscale = char3.charScale;
            _root.takeClick._visible = true;
            _root.hideMenu();
            _root.hideChat();
            _root.responding = false;
            _root.hideSay(char.targetPlayer);
            _root.hideSay(char);
            char.targetHor = true;
            char.targetVer = true;
            char.trackingClip = false;
            char.tracking = true;
            useTargetControl = true;
            char.targetPlayer = char3;
            char3.targeted = true;
         }
      }
      else
      {
         char3.interaction = "none";
         char2.interaction = "none";
         char4.talkyText = "Where do you think\nyou're going!";
         char3.id = "hit";
         if(char._x > 850)
         {
            char3.targetX = char._x;
            if(char._y < char3._y)
            {
               char3.targetY = char._y - 100;
               char3.targetVer = true;
            }
            else
            {
               char3.targetY = char3._y;
               char3.targetVer = false;
            }
         }
         else
         {
            char3.targetX = char3._x;
            char3.targetY = char3._y;
         }
      }
   };
   if(!char.avatar.checkItem(79) && !char.avatar.checkEvent("openedSphinx"))
   {
      btnBag.onRollOver = _root.useArrow;
      btnBag.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      btnBag.targetFunction = function()
      {
         _root.takeClick._visible = true;
         _root.manualSay(char, "Hmm, what's this?");
         char.sayFunction = function()
         {
            char.avatar.getItem(79);
            _root.pickedItem = 79;
            _root.popup("getcard.swf");
            btnBag._visible = false;
            char.sayFunction = null;
            _root.takeClick._visible = false;
         };
      };
   }
   char4.stopping = false;
   createEmptyMovieClip("checkPos2", this.getNextHighestDepth());
   checkPos2.onEnterFrame = function()
   {
      if(char._x > char4._x && char4._visible)
      {
         char4.stopping = true;
         char4.interaction = "phrase";
         _root.takeClick._visible = true;
         _root.hideMenu();
         _root.hideChat();
         _root.responding = false;
         _root.hideSay(char.targetPlayer);
         _root.hideSay(char);
         char.targetHor = true;
         char.targetVer = true;
         char.tracking = true;
         char.trackingClip = false;
         useTargetControl = true;
         char.targetPlayer = char4;
         char4.targeted = true;
      }
   };
   char4.targetFunction = function()
   {
      if(!char4.stopping)
      {
         char4.interaction = "chat";
      }
      char4.stopping = false;
      _root.takeClick._visible = false;
   };
   if(char.avatar.checkEvent("calledVince"))
   {
      clearNPC();
   }
}
function useMoonstone()
{
   _root.takeClick._visible = true;
   placing = true;
   char.clickClipTarget(moonstoneHit);
}
function placeMoonstone()
{
   char.avatar.completeEvent("openedSphinx");
   char.avatar.deleteItem(79);
   _root.pickedItem = 79;
   _root.giveTarget = char;
   _root.popup("givecard.swf");
   char.giveFunction = function()
   {
      doorHit._visible = false;
      moonstoneHit._visible = false;
      moonstone.nextFrame();
      door.wait = 0;
      door.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait == 30)
         {
            panChar = door;
            door.shine._visible = true;
            door.shine.t = 0;
            door.shine.onEnterFrame = function()
            {
               this._rotation += 4;
               this.t += 0.2;
               this._alpha = 25 * Math.sin(this.t) + 75;
            };
         }
         else if(this.wait > 45)
         {
            this._y += 2;
            if(this._y > 1382)
            {
               delete this.onEnterFrame;
               this._visible = false;
               panChar = char;
               _root.takeClick._visible = false;
            }
         }
      };
   };
}
function phoneCall()
{
   delete checkPos.onEnterFrame;
   delete checkPos2.onEnterFrame;
   _root.takeClick._visible = true;
   panChar = char4;
   ringTarget.wait = 0;
   ringTarget.onEnterFrame = function()
   {
      this.wait++;
      if(this.wait == 40)
      {
         _root.showSound("ring", this._x, this._y, 3);
      }
      else if(this.wait == 90)
      {
         _root.manualSay(char4, "Now where did\nI put my phone?");
         char4.sayFunction = function()
         {
            char4.clickClipTarget(char4Target);
            ringTarget.wait = 0;
            ringTarget.onEnterFrame = function()
            {
               this.wait++;
               if(this.wait == 40)
               {
                  panChar = door;
               }
               if(this.wait == 60)
               {
                  delete this.onEnterFrame;
                  _root.manualSay(char2, "Vince isn't looking,\nlet's make a run for it!");
                  char2.sayFunction = function()
                  {
                     char2.canRun = char3.canRun = true;
                     char2.clickClipTarget(char2Target);
                     char3.clickClipTarget(char3Target);
                     char2Target.onEnterFrame = function()
                     {
                        if(char2._x < this._x + 10)
                        {
                           delete this.onEnterFrame;
                           char.avatar.completeEvent("calledVince");
                           clearNPC();
                           panChar = char;
                           _root.takeClick._visible = false;
                        }
                     };
                  };
               }
            };
         };
      }
   };
}
function clearNPC()
{
   delete char2.onEnterFrame;
   loader2.unloadClip(char2);
   delete char3.onEnterFrame;
   loader3.unloadClip(char3);
   delete char4.onEnterFrame;
   loader4.unloadClip(char4);
   delete checkPos.onEnterFrame;
   delete checkPos2.onEnterFrame;
   char1.talkyText = "Looks like the\ncoast is clear.";
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16768401, 0, "squint", 14, "goat5", "egyptArch", "bald", "egyptArch", "egyptArch", 1, 1, "egyptArch", "egyptArch");
   char4.avatar.nextFrame();
   char2.createNPC(50, 50, 0, 0, "specific", 1, null, 12025416, 4796957, "squint", 14, "shadow2", 1, "egyptDigger", "egyptDigger", 1, 1, "shovel", 1, 1);
   char2.avatar.nextFrame();
   char2.avatar.meanEyes();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 12025416, 4796957, "squint", 14, 1, "egyptDigger", "egyptDigger", "egyptDigger", 1, 1, "shovel", 1, 1);
   char3.avatar.nextFrame();
   char3.avatar.meanEyes();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6373409, 2891798, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2750;
upLimit = 0;
downLimit = 1380;
roomName = "Pyramid 1";
roomNo = 125;
hasItems = false;
door.setMask(doorMask);
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 4;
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
