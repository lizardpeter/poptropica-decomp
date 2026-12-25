function init()
{
   if(char.avatar.checkItem(1008))
   {
      holes.foundCapsule = true;
      nate.removeMovieClip();
   }
   nate._x = char._x;
   nate._y = baseGround;
   nate.createNPC(0,0,0,0);
   nate.avatar.nextFrame();
   nate.followPlayer(char);
   nate.interaction = "phrase";
   nate.talkyText = "Hey, what\'s the hurry to find\nthe time capsule? Let\'s take\na break and have some fun!";
   if(char.avatar.checkEvent("rangSchoolBell"))
   {
      girls._visible = false;
   }
   else
   {
      holes.foundCapsule = true;
      girls.onRollOver = _root.useArrow;
      girls.onPress = function()
      {
         char.clickClipTarget(this);
      };
      girls.targetFunction = function()
      {
         char._xscale = - char.charScale;
         _root.manualSay(char,"Uh, excuse me.\nShouldn\'t you be\ngetting to class?");
         char.sayFunction = function()
         {
            char.sayFunction = null;
            _root.manualSay(nate,"They\'re ignoring you. I\'m used to\nthat. They\'ll just keep yakking away\nuntil the school bell rings.");
         };
      };
   }
}
function init2()
{
   nate._x = char._x;
   nate._y = char._y;
}
function useTreat()
{
   if(char._y != baseGround)
   {
      _root.manualSay(char,"I\'ll need to get down\non the ground first.");
   }
   else if(char._x > 890 && char._x < 1050 && girls._visible)
   {
      _root.manualSay(char,"These girls are\nin the way!");
   }
   else
   {
      _root.takeClick._visible = true;
      char.speed = 0;
      char.avatar.item.gotoAndStop("cracker");
      char.action("place");
   }
}
function placeTreat()
{
   char.avatar.item.gotoAndStop(1);
   treat._visible = true;
   treat._x = char._x - char._xscale / char.charScale * 25;
   treatWait = 0;
   onEnterFrame = function()
   {
      treatWait++;
      if(treatWait > 20)
      {
         delete onEnterFrame;
         _root.manualSay(char,"Here boy!");
      }
   };
   char.sayFunction = function()
   {
      char.sayFunction = null;
      if(treat._x > char._x)
      {
         treat.offsetX = 50;
      }
      else
      {
         treat.offsetX = -50;
      }
      treat.onEnterFrame = function()
      {
         spitsy.targetX = this._x + this.offsetX;
         this.delX = this._x + this.offsetX - spitsy._x;
         if(spitsy.speed == 0)
         {
            if(this.offsetX < 0)
            {
               spitsy._xscale = -100;
            }
            else
            {
               spitsy._xscale = 100;
            }
            spitsy.speed = 0;
            spitsy.targetX = spitsy._x;
            spitsy.avatar.gotoAndPlay("dig");
            delete this.onEnterFrame;
            _root.takeClick._visible = false;
         }
      };
      spitsy.engaged = true;
      spitsy.targetX = treat._x + treat.offsetX;
   };
}
function getCapsule()
{
   _root.takeClick._visible = true;
   char.clickClipTarget(holeTarget);
   holeTarget.targetFunction = function()
   {
      char.action("place");
   };
   placeFunction = function()
   {
      _root.takeClick._visible = false;
      _root.popup("bignate_capsule.swf",true);
      placeFunction = placeTreat;
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   spitsy.createNPC(400,250,0,0);
   spitsy.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1106;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1517;
upLimit = 0;
downLimit = 1160;
roomName = "School Playground";
roomNo = 144;
hasItems = false;
attachMovie("Nate","nate",getNextHighestDepth());
placeFunction = placeTreat;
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
