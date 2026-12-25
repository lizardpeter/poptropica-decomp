function init()
{
   if(char.avatar.checkEvent("gotHauntedItem1"))
   {
      item1._visible = false;
      delete item1.onEnterFrame;
   }
   if(char.avatar.checkEvent("gotHauntedItems"))
   {
      bgVector.statue._x -= 120;
      _root.makeBackground();
      s1._x -= 120;
      s2._x -= 120;
      tombText._x -= 120;
      hideText._visible = false;
   }
   else
   {
      exitCrypt._visible = false;
   }
   if(char.avatar.checkEvent("unlockedHauntedDoor"))
   {
      lock._visible = false;
   }
   else
   {
      exitHouse._visible = false;
   }
}
function init2()
{
   if(char._x > 2400)
   {
      _root.takeClick._visible = true;
      savedEnterFrame = char.onEnterFrame;
      delete char.onEnterFrame;
      char.avatar.gotoAndPlay("stand");
      char._rotation = 90;
      char._y += 45;
      char._xscale = char.charScale;
      dirt._x = char._x - 20;
      char.onEnterFrame = function()
      {
         this._rotation -= 2;
         this._y -= 1;
         if(this._rotation <= 0)
         {
            this._rotation = 0;
            this.onEnterFrame = savedEnterFrame;
            _root.takeClick._visible = false;
            delete dirt.onEnterFrame;
         }
      };
   }
   else
   {
      delete dirt.onEnterFrame;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1262;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2624;
upLimit = 0;
downLimit = 1305;
roomName = "Haunted House Exterior";
roomNo = 0;
hasItems = false;
_root.createEmptyMovieClip("hauntedIface", _root.navDepth - 100);
_root.hauntedIface.loadMovie("popups/haunted/haunted_if.swf");
btnDoor.onRollOver = _root.useArrow;
btnDoor.onRelease = function()
{
   char.clickClipTarget(this);
};
btnDoor.targetFunction = function()
{
   _root.manualSay(char, "It's all boarded up.");
};
lock.onRollOver = _root.useArrow;
lock.onRelease = function()
{
   char.clickClipTarget(this);
};
lock.targetFunction = function()
{
   if(char.avatar.checkEvent("gotHauntedItem1"))
   {
      lock.nextFrame();
      delete lock.onRollOver;
      delete lock.onRelease;
      exitHouse._visible = true;
      char.avatar.completeEvent("unlockedHauntedDoor");
      _root.manualSay(char, "It's unlocked now,\nbut do I really want\nto go in there?");
   }
   else
   {
      _root.manualSay(char, "It's locked.");
   }
};
var count = 0;
Debris.onEnterFrame = function()
{
   if(Math.random() >= 0.02)
   {
      return;
   }
   count++;
   var _loc2_ = this.duplicateMovieClip("d" + count, count);
   _loc2_.gotoAndStop(Math.ceil(Math.random() * _loc2_._totalframes));
   _loc2_.t = 0;
   _loc2_.speed = Math.random() * 0.1 + 0.1;
   _loc2_.r = Math.random() * 100 + 50;
   _loc2_._x = char._x - 700;
   _loc2_._y += Math.random() * 200 - 100;
   _loc2_._xscale = _loc2_._yscale = Math.random() * 50 + 50;
   _loc2_.bx = _loc2_._x;
   _loc2_.by = _loc2_._y;
   _loc2_.onEnterFrame = function()
   {
      this.t -= this.speed;
      this.bx += 10;
      this._x = this.bx + this.r * Math.cos(this.t);
      this._y = this.by + this.r * Math.sin(this.t);
      this._rotation = 90 * Math.sin(this.t);
      if(this._x > char._x + 700)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   };
};
_root.makeBackground();
_root.makeBackdrop();
_root.loadSceneChars(0);
