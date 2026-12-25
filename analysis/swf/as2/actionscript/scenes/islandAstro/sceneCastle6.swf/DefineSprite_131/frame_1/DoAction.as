function init()
{
   if(char.avatar.checkEvent("openedDungeonGrate"))
   {
      grate._visible = false;
      grateMask._visible = false;
      lever.play();
   }
   else
   {
      grate.setMask(grateMask);
      lever.onRollOver = _root.useArrow;
      lever.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      lever.targetFunction = function()
      {
         char.avatar.completeEvent("openedDungeonGrate");
         delete this.onRollOver;
         delete this.onRelease;
         lever.play();
         panChar = grate;
         _root.takeClick._visible = true;
         grate.onEnterFrame = function()
         {
            if(this._y > 363)
            {
               this._y -= 1;
            }
            else
            {
               delete this.onEnterFrame;
               panChar = char;
               _root.takeClick._visible = false;
            }
         };
      };
   }
   doorExit.savedRelease = doorExit.onRelease;
   if(char.avatar.checkItem(114) || char.avatar.checkItem(115) || char.avatar.checkEvent("gotMerlin"))
   {
      item114._visible = false;
      item114.id = null;
   }
   else
   {
      doorExit.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      doorExit.targetFunction = function()
      {
         _root.manualSay(char,"Maybe I should grab that\ncheese before I leave.");
      };
      item114.onEnterFrame = function()
      {
         if(!this._visible)
         {
            _root.trc("got cheese\n");
            delete this.onEnterFrame;
            doorExit.onRelease = doorExit.savedRelease;
         }
      };
   }
   if(char._x > 738)
   {
      wall.swapDepths(char);
      wallHit._x -= 65;
      inCell = true;
   }
   else
   {
      onEnterFrame = function()
      {
         if(char._x > 660)
         {
            panChar = droidTarget;
         }
         else if(!_root.takeClick._visible)
         {
            panChar = char;
         }
      };
      droid.onRollOver = _root.useArrow;
      droid.onRelease = function()
      {
         _root.manualSay(char1,"01100010 01100001\n01110010 01100100");
      };
   }
   if(char.avatar.checkEvent("destroyedDroid"))
   {
      removeDroid();
      inCell = false;
   }
   else
   {
      fuel._y += 200;
   }
   if(char.avatar.checkEvent("madeRocket"))
   {
      merlin.removeMovieClip();
   }
   else if(char.avatar.checkEvent("gotMerlin") && char._x > 700)
   {
      wall.swapDepths(getNextHighestDepth());
      char.swapDepths(getNextHighestDepth());
      merlin._x = char._x;
      merlin._y = char._y;
      prepFuel();
   }
   else
   {
      merlin.removeMovieClip();
   }
   if(char.avatar.checkItem(110) || char.avatar.checkEvent("madeRocket"))
   {
      fuel._visible = false;
      fuel.id = null;
      delete fuel.onEnterFrame;
   }
}
function init2()
{
   if(inCell)
   {
      wait = 0;
      _root.takeClick._visible = true;
      onEnterFrame = function()
      {
         char1.targetX = 1000;
         wait++;
         if(wait == 20)
         {
            droid.eye.play();
            _root.manualSay(char1,"Intrusion. Self destruct.");
            delete onEnterFrame;
         }
      };
      char1.sayFunction = function()
      {
         char1.sayFunction = null;
         destroyDroid();
         _root.takeClick._visible = false;
      };
   }
}
function destroyDroid()
{
   char.avatar.completeEvent("destroyedDroid");
   count = 2000;
   i = 1;
   while(i <= 10)
   {
      count++;
      smoke = Smoke.duplicateMovieClip("smoke" + count,count);
      makeParticle(smoke,0,0.85);
      i++;
   }
   i = 1;
   while(i <= 10)
   {
      count++;
      piece = Piece.duplicateMovieClip("piece" + count,count);
      makeParticle(piece,1.5,1);
      i++;
   }
   removeDroid();
   panChar = fuel;
   fuel._x = droid._x;
   fuel._y = droid._y;
   fuel.vx = -20;
   fuel.vy = -12;
   fuel.onEnterFrame = function()
   {
      this.vy += 1.5;
      this._x += this.vx;
      this._y += this.vy;
      this._rotation -= 10;
      if(this._y >= baseGround)
      {
         delete this.onEnterFrame;
         this._y = baseGround;
         this._rotation = 0;
         panChar = char;
         prepFuel();
      }
   };
}
function makeParticle(clip, grav, damp)
{
   clip._x = droid._x + Math.random() * 40 - 20;
   clip._y = droid._y + Math.random() * 60 - 40;
   clip.vx = (clip._x - droid._x) / 2;
   clip.vy = (clip._y - droid._y) / 2;
   clip._xscale = clip._yscale = Math.random() * 50 + 75;
   clip._rotation = Math.random() * 360;
   clip.gravity = grav;
   clip.damp = damp;
   clip.onEnterFrame = function()
   {
      this.vy += this.gravity;
      this.vx *= this.damp;
      this.vy *= this.damp;
      this._x += this.vx;
      this._y += this.vy;
      this._xscale = this._yscale -= 5;
      if(this._xscale < 5)
      {
         this.removeMovieClip();
      }
   };
}
function removeDroid()
{
   droid._visible = false;
   delete droid.onEnterFrame;
   delete char1.onEnterFrame;
   loader1.unloadClip(char1);
}
function prepFuel()
{
   fuel.onEnterFrame = function()
   {
      if(this.hitTest(merlin))
      {
         this.id = "hit";
         this.item = 110;
         this.funcName = "itemHit";
         this.onEnterFrame = function()
         {
            this._x += (merlin._x - this._x) / 3;
            this._y += (merlin._y + 20 - this._y) / 3;
         };
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   char1._visible = false;
   char1.charScale = 150;
   _root.nextFrame();
}
baseGround = 444;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1350;
upLimit = 0;
downLimit = 498;
roomName = "Castle Dungeon";
roomNo = 169;
hasItems = false;
_root.panMax = 20;
createEmptyMovieClip("merlin",getNextHighestDepth());
merlin.loadMovie("popups/merlin.swf");
_root.makeBackground();
var Chars = new Array();
numChars = 1;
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
