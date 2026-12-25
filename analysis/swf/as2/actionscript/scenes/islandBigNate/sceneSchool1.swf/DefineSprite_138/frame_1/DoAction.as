function init()
{
   if(char.avatar.checkItem(1008) || char.avatar.checkEvent("foundCapsule"))
   {
      gina.talkyText = "So I suppose you think\nyou\'re heroes now.";
      nate.talkyText = "Remind me why saving the\nschool was a good thing.";
   }
   else
   {
      godfrey._visible = false;
      gina.sayFunction = function()
      {
         _root.manualSay(nate,"Let me guess, Gina.\nYou\'ll save the school.");
      };
      nate.talkyText = "Gina is such a pain.";
   }
   nate.createNPC(0,0,0,0);
   nate.avatar.nextFrame();
   nate.avatar.mouthFrame = 2;
   nateFollow();
   nate.interaction = "phrase";
   if(char.avatar.checkEvent("turnedLightHouse"))
   {
      seagull._visible = false;
      delete seagull.onEnterFrame;
      bell.onRollOver = _root.useArrow;
      bell.onRelease = function()
      {
         char.clickClipTarget(bellTarget);
      };
      bellTarget.targetFunction = function()
      {
         ringBell();
         char._xscale = - char.charScale;
      };
   }
   if(char.avatar.checkEvent("rangSchoolBell"))
   {
      bell.clapper._visible = true;
   }
   else
   {
      bell.clapper._visible = false;
   }
}
function init2()
{
   if(!char.avatar.checkItem(1008) && char.avatar.checkEvent("foundCapsule"))
   {
      _root.takeClick._visible = true;
      godfrey.talkyText = "Thanks to you, the\nschool can remain open!";
      _root.responding = false;
      char.targetHor = true;
      char.targetVer = true;
      char.tracking = true;
      useTargetControl = true;
      char.targetPlayer = godfrey;
      godfrey.targeted = true;
      godfrey.sayFunction = function()
      {
         godfrey.sayFunction = null;
         godfrey.talkyText = "Just remember: saving the\nschool means you also\nsaved the detention room!\nI\'ll be watching you!";
         gina.talkyText = "So I suppose you think\nyou\'re heroes now.";
         _root.manualSay(nate,"Uh... and why exactly\nis that a good thing?");
         nate.talkyText = "Remind me why saving the\nschool was a good thing.";
         nate.sayFunction = function()
         {
            nate.sayFunction = null;
            _root.takeClick._visible = false;
            char.avatar.getItem(1008);
            _root.pickedItem = 1008;
            _root.popup("congrats.swf");
         };
      };
   }
}
function nateFollow()
{
   nate.checkHits = true;
   createEmptyMovieClip("checkPos",getNextHighestDepth());
   checkPos.onEnterFrame = function()
   {
      if(char.speed == 0 && !nate.engaged && char._x > 100 && char._x < rightLimit - 100)
      {
         nate.targetX = char._x + 100 * Math.abs(char._xscale) / char._xscale;
      }
   };
}
function ringBell()
{
   if(bell.clapper._visible)
   {
      if(!char.avatar.checkEvent("rangSchoolBell"))
      {
         char.avatar.completeEvent("rangSchoolBell");
         bellWait = 0;
         _root.takeClick._visible = true;
         onEnterFrame = function()
         {
            bellWait++;
            if(bellWait > 60)
            {
               delete onEnterFrame;
               _root.manualSay(char,"Looks like those\ngirls are finally\ncoming in from recess.");
               _root.takeClick._visible = false;
            }
         };
      }
      _root.showSound("ring",bell._x + 50,bell._y,3);
   }
   else
   {
      _root.manualSay(char,"The bell is\nmissing its clapper.");
   }
   bell.speed = -5;
   bell.t = 0;
   bell.mag = 18;
   bell.onEnterFrame = function()
   {
      this.accel = (- this._rotation) / 20;
      this.speed += this.accel;
      this.speed *= 0.98;
      this._rotation += this.speed;
      this.t += 0.5;
      this.clapper._rotation = this.mag * Math.sin(this.t);
      if(this.mag > 0)
      {
         this.mag -= 0.5;
      }
      else
      {
         this.mag = 0;
      }
   };
}
function useClapper()
{
   if(char.avatar.checkEvent("turnedLightHouse"))
   {
      bell.clapper._visible = true;
      char.clickClipTarget(bellTarget);
      char.avatar.deleteItem(101);
   }
   else
   {
      _root.manualSay(char,"I\'m not going near\nthe bell with that\ncrazy seagull around!");
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   gina.createNPC(0,0,0,0);
   gina.avatar.nextFrame();
   godfrey.createNPC(0,0,0,0);
   godfrey.avatar.nextFrame();
   godfrey._xscale *= -1;
   godfrey.avatar.mouthFrame = 2;
   _root.nextFrame();
}
baseGround = 1776;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1596;
upLimit = 0;
downLimit = 1835;
roomName = "School 1";
roomNo = 148;
hasItems = false;
attachMovie("Nate","nate",getNextHighestDepth(),{_x:800,_y:baseGround});
frog.swapDepths(1000);
seagull.startX = seagull._x;
seagull.startY = seagull._y;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
