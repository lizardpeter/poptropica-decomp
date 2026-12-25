function initChars()
{
   player.createBackPlayer();
   player.avatar.nextFrame();
   player.nextFrame();
   player._xscale = -100;
   player.setMask(helicopter.doorMask);
   pilot.createNPC(0, 0, 0, 0, "specific", 1, 1, 16639926, 5323563, 2, 15, "shadow2", "SVheli", 1, "svrn01", "svrn01", 1, 1, 1, "mthshopkeeper");
   pilot.avatar.nextFrame();
   pilot.nextFrame();
   pilot._xscale = -100;
   pilot.avatar.hand1._x -= 130;
   pilot.avatar.hand2._x -= 45;
   pilot.avatar.hand1._y -= 70;
   pilot.avatar.hand2._y -= 70;
   delete pilot.onRollOver;
   delete pilot.onPress;
   delete player.onRollOver;
   delete player.onPress;
   init();
}
function init()
{
   if(_root.desc == "VillainMain")
   {
      landX = 800;
      landY = 966;
      landRot = 0;
      island = "Villain";
      if(char.avatar.checkEvent("villain_inOcean") && char.avatar.checkItem(1030) == false)
      {
         desc = "Ocean";
         xdest = 1245;
         ydest = 1613;
      }
      else
      {
         desc = "PrisonExterior";
         xdest = 1689;
         ydest = 743;
      }
   }
   if(_root.desc == "PrisonExterior")
   {
      landX = 1636;
      landY = 747;
      landRot = -4;
      island = "Villain";
      desc = "VillainMain";
      xdest = 857;
      ydest = 981;
   }
   if(_root.desc == "Ocean")
   {
      landX = 1190;
      landY = 1580;
      landRot = 0;
      island = "Villain";
      desc = "VillainMain";
      xdest = 857;
      ydest = 981;
   }
   if(char.avatar.checkEvent("villain_inHelicopter"))
   {
      playerInHelicopter = true;
      char._visible = false;
      player._visible = true;
      land();
   }
   else
   {
      player._visible = false;
      var wait = 0;
      this.onEnterFrame = function()
      {
         wait++;
         if(wait > 30)
         {
            _parent.panChar = this;
            land();
         }
      };
   }
}
function land()
{
   var ease = 0.02;
   this.onEnterFrame = function()
   {
      lastX = this._x;
      lastY = this._y;
      this._x += (landX - this._x) * ease;
      this._y += (landY - this._y) * ease;
      this._rotation += (landRot - this._rotation) * ease;
      vx = this._x - lastX;
      vy = this._y - lastY;
      if(ease < 0.05)
      {
         ease += 0.0002;
      }
      if(Math.abs(landX - this._x) < 3 && Math.abs(landY - this._y) < 3)
      {
         if(playerInHelicopter)
         {
            char._visible = true;
            player._visible = false;
            liftOff();
         }
         else
         {
            _root.takeClick._visible = false;
            _parent.panChar = char;
            helicopter.door.gotoAndStop(2);
            _parent.helicopterExit.targetFunction = function()
            {
               _root.takeClick._visible = true;
               char._visible = false;
               player._visible = true;
               helicopter.door.gotoAndStop(1);
               char.avatar.completeEvent("villain_inHelicopter");
               landed = false;
               liftOff();
            };
            landed = true;
            delete this.onEnterFrame;
         }
      }
   };
}
function liftOff()
{
   ax = 0;
   ay = -0.5;
   wait = 0;
   onEnterFrame = flyOut;
}
function flyOut()
{
   vx += ax;
   vy += ay;
   vx *= damp;
   vy *= damp;
   this._x += vx;
   this._y += vy;
   if(this._rotation < 0)
   {
      this._rotation += 0.1;
   }
   wait++;
   if(wait == 80)
   {
      if(playerInHelicopter)
      {
         char.avatar.deleteEvent("villain_inHelicopter");
      }
   }
   if(wait > 120)
   {
      if(playerInHelicopter)
      {
         this._x = startX;
         this._y = startY;
         _root.takeClick._visible = false;
         playerInHelicopter = false;
         delete _root.camera.scene.helicopterExit.onEnterFrame;
         delete _root.camera.scene.adHit.onEnterFrame;
         _root.camera.scene.helicopterExit.removeMovieClip(this);
         _root.camera.scene.adHit.removeMovieClip(this);
         _root.camera.scene.helicopter.unloadMovie(this);
      }
      else if(char.avatar.checkEvent("villain_rodeInHelicopter"))
      {
         char.loadScene(desc, xdest, ydest, island);
      }
      else
      {
         char.loadScene("HelicopterRide", 528.35, 325.3, "Villain");
      }
      delete this.onEnterFrame;
   }
}
function moveHit()
{
   if(!landed)
   {
      this._x += vx;
      this._y += vy;
   }
}
_root.convertToBitmap(helicopter.bg, true);
char = _parent.char;
player = helicopter.player;
pilot = helicopter.pilot;
vx = 0;
vy = 0;
damp = 0.95;
dir = 1;
var landX = 1636;
var landY = 747;
var landRot = -4;
var island;
var desc;
var xdest;
var ydest;
var landed = false;
var lastX = this._x;
var lastY = this._y;
var startX = this._x;
var startY = this._y;
var playerInHelicopter = false;
player.loadMovie("char.swf");
pilot.loadMovie("char.swf");
this.onEnterFrame = function()
{
   if(player.loadingFinished && pilot.loadingFinished)
   {
      delete onEnterFrame;
      initChars();
   }
};
