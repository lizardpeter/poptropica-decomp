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
   if(!char.avatar.checkEvent("finishedMine"))
   {
      hole._visible = holeExit._visible = false;
   }
   char2.targetFunction = function()
   {
      _root.takeClick._visible = false;
   };
   createEmptyMovieClip("checkPos", this.getNextHighestDepth());
   checkPos.onEnterFrame = function()
   {
      if(char._x > char2._x && char._y > 1200 && char.avatar.facialFrame != "miner1")
      {
         char2.talkyText = "You must have a hard hat\nto enter this area.";
         _root.takeClick._visible = true;
         _root.hideMenu();
         _root.hideChat();
         _root.responding = false;
         _root.hideSay(char.targetPlayer);
         _root.hideSay(char);
         char.targetHor = true;
         char.targetVer = true;
         char.tracking = true;
         useTargetControl = true;
         char.targetPlayer = char2;
         char2.targeted = true;
      }
   };
   fenceHit1.id = fenceHit2.id = null;
}
function startDial()
{
   lights.gotoAndStop(2);
   dial.onEnterFrame = function()
   {
      this.turn += (360 - this.turn) / 8;
      this._rotation = this.turn;
      if(this.turn > 358)
      {
         this.turn = 358;
         dialTray._visible = true;
         dialTray._xscale = dialTray._yscale = 0;
         dialTray.onEnterFrame = function()
         {
            this._x = -_root.camera._x + 50;
            this._y = -_root.camera._y + 430;
            this._xscale = this._yscale += (100 - this._xscale) / 4;
         };
         this.onEnterFrame = function()
         {
            this.turn -= 0.5;
            this._rotation = this.turn;
            dialTray.dial._rotation = this._rotation;
            if(this.turn <= 0)
            {
               this.turn = 0;
               delete this.onEnterFrame;
               lights.gotoAndStop(1);
               fenceOn = true;
               fenceHit1.id = fenceHit2.id = null;
               dialTray.onEnterFrame = function()
               {
                  this._xscale = this._yscale += -this._xscale / 4;
                  if(this._xscale < 5)
                  {
                     delete this.onEnterFrame;
                     this._visible = false;
                  }
               };
            }
         };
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
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "open", "scuba", "beardShort1", "miner1", "bald", "miner2", "miner2", 1, 1, 1, "miner2");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, null, 16768401, 6176512, "open", "scuba", "moustache3", "miner2", "bald", "miner1", "miner1", 1, "pick", 1, "miner1");
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2046;
gravity = 1.5;
leftLimit = 0;
rightLimit = 5184;
upLimit = 0;
downLimit = 1916;
roomName = "Diamond Mine 1";
roomNo = 112;
hasItems = false;
fenceOn = true;
switchTarget.hitArea = switchHit;
switchTarget.onRollOver = _root.useArrow;
switchTarget.onRelease = function()
{
   char.clickClipTarget(this);
};
switchTarget.targetFunction = function()
{
   fenceOn = false;
   fenceHit1.id = fenceHit2.id = "hit";
   startDial();
};
dial.turn = 0;
createEmptyMovieClip("lightTimer", getNextHighestDepth());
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
