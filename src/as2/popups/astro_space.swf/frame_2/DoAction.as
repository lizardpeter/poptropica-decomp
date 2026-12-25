function loadNewShip()
{
   var _loc4_ = new Object();
   _loc4_.onLoadInit = function(target_mc)
   {
      target_mc._xscale = 8;
      target_mc._yscale = 8;
      target_mc._y += target_mc._height / 2;
      target_mc._visible = false;
      statusbar._visible = true;
      camera._visible = true;
      camera.scene.init();
      nextFrame();
   };
   var _loc3_ = new MovieClipLoader();
   _loc3_.addListener(_loc4_);
   if(_root == this)
   {
      _loc3_.loadClip("astro_ship.swf", camera.scene.ship.centered);
   }
   else
   {
      _loc3_.loadClip("popups/astro_ship.swf", camera.scene.ship.centered);
   }
}
function pan()
{
   delX = Math.round((stageWidth / 2 - this.scene.ship._x - this._x) / 4);
   delY = Math.round((stageHeight / 2 - this.scene.ship._y - this._y) / 4);
   panMag = Math.sqrt(delX * delX + delY * delY);
   if(panMag > panMax)
   {
      panRad = Math.atan(delY / delX);
      if(delX >= 0)
      {
         panRad += 3.141592653589793;
      }
      delX = -panMax * Math.cos(panRad);
      delY = -panMax * Math.sin(panRad);
   }
   if(delX > 0)
   {
      if(this._x + delX < this.scene.leftLimit)
      {
         this._x += delX + xOffset;
      }
      else
      {
         this._x = this.scene.leftLimit + xOffset;
      }
   }
   if(delX < 0)
   {
      if(this._x + delX > stageWidth - this.scene.rightLimit)
      {
         this._x += delX + xOffset;
      }
      else
      {
         this._x = stageWidth - this.scene.rightLimit + xOffset;
      }
   }
   if(delY > 0)
   {
      if(this._y + delY < this.scene.upLimit)
      {
         this._y += delY + yOffset;
      }
      else
      {
         this._y = this.scene.upLimit + yOffset;
      }
   }
   if(delY < 0)
   {
      if(this._y + delY > stageHeight - this.scene.downLimit)
      {
         this._y += delY + yOffset;
      }
      else
      {
         this._y = stageHeight - this.scene.downLimit + yOffset;
      }
   }
}
function initCamera()
{
   camera._x = stageWidth / 2 - this.camera.scene.ship._x;
   camera._y = stageHeight / 2 - this.camera.scene.ship._y;
}
function showStatusMessage(what, howLong)
{
   statusbar.marquee.marqueeText._width = 2000;
   statusbar.marquee.marqueeText.text = what;
   statusbar.marquee.marqueeText._width = statusbar.marquee.marqueeText.textWidth + 5;
   statusbar.marquee._x = statusbar.marquee_guide._x + statusbar.marquee_guide._width / 2 - statusbar.marquee.marqueeText.textWidth / 2 - 5;
   statusbar.ship = camera.scene.ship;
   statusbar.counter = 0;
   statusbar.onEnterFrame = function()
   {
      if(!this.ship.destroyed)
      {
         if(this.counter > 30)
         {
            this.marquee._x -= 1.5;
            if(this.marquee_guide._x >= this.marquee._x + this.marquee._width)
            {
               delete this.onEnterFrame;
            }
         }
         this.counter++;
      }
   };
}
function setStatusLife(toWhat)
{
   if(toWhat > 100)
   {
      toWhat = 100;
   }
   if(toWhat < 0)
   {
      toWhat = 0;
   }
   statusbar.life.circle._rotation = 0 - (100 - toWhat) * 1.8;
}
function changeStatusLife(howMuch)
{
   if(camera.scene.ship.shieldStrength)
   {
      shields = camera.scene.ship.shieldStrength;
   }
   else
   {
      shields = 1;
   }
   rot = statusbar.life.circle._rotation;
   diff = howMuch;
   if(rot + diff < -180)
   {
      camera.scene.shipDestroyed();
      statusbar.life.circle._rotation = -180;
   }
   else if(rot + diff > 0)
   {
      statusbar.life.circle._rotation = 0;
   }
   else
   {
      statusbar.life.circle._rotation += diff;
   }
}
function showPopup(what)
{
   popup = this.attachMovie("popup", "popup", this.getNextHighestDepth());
   popup._x = (stageWidth - popup._width) / 2;
   popup._y = (stageHeight - popup._height) / 2;
   popup.messageText.text = what;
}
function shakeScreen(howMuch, howLong) /*: 2 0 0 */
{
   if(!howMuch)
   {
      howMuch = 5;
   }
   if(!howLong)
   {
      howLong = 15;
   }
   depth = this.getNextHighestDepth();
   shaker = createEmptyMovieClip("shaker" + depth, depth);
   shaker.camera = this;
   shaker.i = 0;
   shaker.howLong = howLong;
   shaker.howMuch = howMuch;
   shaker.base = this;
   shaker.onEnterFrame = function()
   {
      this.i++;
      switch(this.i % 4)
      {
         case 0:
            this.base.xOffset += this.howMuch;
            break;
         case 1:
            this.base.yOffset += this.howMuch;
            break;
         case 2:
            this.base.xOffset -= this.howMuch;
            break;
         case 3:
            this.base.yOffset -= this.howMuch;
            break;
      }
      if(this.i > this.howLong)
      {
         this.base.xOffset = 0;
         this.base.yOffset = 0;
         delete this.onEnterFrame;
         this.removeMovieClip;
      }
   };
}
stop();
camera._xscale = 100;
camera._yscale = 100;
camera._visible = false;
statusbar._visible = false;
cardBtn._visible = false;
var planets = this.camera.scene.planets_mc;
var locations = new Array();
locations.Ice = {x: planets.Ice._x, y: planets.Ice._y};
locations.Fire = {x: planets.Fire._x, y: planets.Fire._y};
locations.Jungle = {x: planets.Jungle._x, y: planets.Jungle._y};
locations.Home = {x: planets.Home._x, y: planets.Home._y};
locations.Moon = {x: planets.Moon._x, y: planets.Moon._y};
locations.Sword = {x: planets.Sword._x, y: planets.Sword._y};
locations.blackhole = {x: planets.blackhole._x, y: planets.blackhole._y};
if(_root == this)
{
   lastLocation = "Moon";
}
else
{
   lastLocation = _root.camera.scene.planet;
}
var events = new Array();
events.sharksKilled = _root.char.avatar.checkEvent("killedSharks");
panMax = 50;
camera.onEnterFrame = pan;
xOffset = 0;
yOffset = 0;
loadNewShip();
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("target");
};
cardBtn.onRollOver = function()
{
   _root.useArrow();
};
cardBtn.scene = camera.scene;
cardBtn.expanded = false;
cardBtn.onRelease = function()
{
   if(cardBtn.expanded == false)
   {
      if(!this.scene.ship.destroyed)
      {
         this.expanded = true;
         this.scene.ship.destroyed = true;
         statusbar.teleport_btn.enabled = false;
         this.onEnterFrame = function()
         {
            this._xscale = this._yscale += (100 - this._xscale) / 4;
            if(this._xscale >= 99)
            {
               this._xscale = this._yscale = 100;
               delete this.onEnterFrame;
            }
         };
      }
   }
   else
   {
      this.expanded = false;
      this.scene.ship.destroyed = false;
      statusbar.teleport_btn.enabled = true;
      this.onEnterFrame = function()
      {
         this._xscale = this._yscale -= (this._xscale - 10) / 4;
         if(this._xscale <= 10)
         {
            this._xscale = this._yscale = 10;
            delete this.onEnterFrame;
         }
      };
   }
};
