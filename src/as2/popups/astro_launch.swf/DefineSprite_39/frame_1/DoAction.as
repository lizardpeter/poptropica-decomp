function makeForeground(source_mc, base, bg, rightLim, downLim)
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.fgVector;
   }
   if(!fg)
   {
      fg = base.fg;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, fg, rightLim, downLim, true, 16777215);
}
function makeBackground(source_mc, base, bg, rightLim, downLim) /*: 6 2 1 4 3 5 */
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.bgVector;
   }
   if(!bg)
   {
      bg = base.bg;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, bg, rightLim, downLim, true, 16777215);
}
function makeBackdrop(source_mc, base, bd, rightLim, downLim) /*: 7 3 2 5 4 6 */
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.bdVector;
   }
   if(!bd)
   {
      bd = base.bd;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, bd, rightLim, downLim, false, 4294967295.0, _root.bdScale);
}
function makeBitmap(source_mc, base, cont, mc_width, mc_height, transparent, fill, scale) /*: 18 10 12 14 17 16 11 13 15 */
{
   if(!scale)
   {
      scale = 1;
   }
   var _loc8_ = Math.ceil(mc_width / 2800);
   var _loc9_ = Math.ceil(mc_height / 2800);
   var _loc5_ = Math.ceil(mc_width / _loc8_);
   var _loc6_ = Math.ceil(mc_height / _loc9_);
   var _loc4_ = new flash.geom.Matrix();
   _loc4_.scale(scale, scale);
   var _loc7_ = undefined;
   var _loc3_ = undefined;
   for(var _loc2_ = 0; _loc2_ < _loc8_; _loc2_++)
   {
      for(_loc1_ = 0; _loc1_ < _loc9_; _loc1_++)
      {
         _loc7_ = base["bm" + _loc2_ + "_" + _loc1_] = new flash.display.BitmapData(_loc5_, _loc6_, transparent, fill);
         _loc3_ = cont.createEmptyMovieClip("mc" + _loc2_ + "_" + _loc1_, _loc2_ + _loc1_ * _loc8_);
         _loc3_.attachBitmap(_loc7_, 1);
         _loc4_.tx = -_loc2_ * _loc5_;
         _loc4_.ty = -_loc1_ * _loc6_;
         _loc7_.draw(source_mc, _loc4_);
         _loc3_._x = _loc2_ * _loc5_ - _loc2_;
         _loc3_._y = _loc1_ * _loc6_ - _loc1_;
      }
   }
   source_mc._visible = false;
}
function flyMeToTheMoon()
{
   switch(animateState)
   {
      case 0:
         launchFromPlanet();
         break;
      case 1:
         flyTowardMoon();
         break;
      case 2:
         runOutOfGas();
         break;
      case 3:
         crashOnMoon();
         break;
      case 4:
         crash();
         break;
      default:
         trace("invalid state");
   }
}
function launchFromPlanet()
{
   if(Math.sqrt(dwx * dwx + dwy * dwy) > 20)
   {
      delX = ship._x - Home._x;
      delY = ship._y - Home._y;
      dwx = waypoint1._x - ship._x;
      dwy = waypoint1._y - ship._y;
      ang = Math.atan2(dwy, dwx);
      dist = Math.sqrt(delX * delX + delY * delY);
      if(dist <= Home._width / 2)
      {
         vel += 0.1;
         ship._xscale = ship._yscale = SCALE * dist / (Home._width / 2);
         flame(SCALE * dist / (Home._width / 2));
      }
      else
      {
         ship._xscale = ship._yscale = SCALE;
         flame();
      }
      ship._x += vel * Math.cos(ang);
      ship._y += vel * Math.sin(ang);
   }
   else
   {
      dwx = waypoint2._x - ship._x;
      dwy = waypoint2._y - ship._y;
      flyTowardMoon();
      animateState = 1;
   }
}
function flyTowardMoon()
{
   if(Math.sqrt(dwx * dwx + dwy * dwy) > 20)
   {
      counter++;
      vel -= 0.03333333333333333;
      dwx = waypoint2._x - ship._x;
      dwy = waypoint2._y - ship._y;
      ang = Math.atan2(dwy, dwx);
      if(!(counter % 3))
      {
         ship._xscale = ship._yscale = SCALE;
         flame();
      }
      ship._x += vel * Math.cos(ang);
      ship._y += vel * Math.sin(ang);
   }
   else
   {
      dwx = waypoint3._x - ship._x;
      dwy = waypoint3._y - ship._y;
      counter = 0;
      runOutOfGas();
      animateState = 2;
   }
}
function runOutOfGas()
{
   var _loc2_ = Math.sqrt(dwx * dwx + dwy * dwy);
   if(_loc2_ < 150)
   {
      if(!this.sb)
      {
         depth = this.getNextHighestDepth();
         sb = this.attachMovie("speechBubble", "sb", depth);
         sb._xscale = sb._yscale = 10;
      }
      if(this.sb._xscale < 100)
      {
         this.sb._xscale = this.sb._yscale += (100 - this.sb._xscale) / 4;
      }
      this.sb._x = ship._x;
      this.sb._y = ship._y;
   }
   if(_loc2_ > 20)
   {
      vel -= 0.03333333333333333;
      dwx = waypoint3._x - ship._x;
      dwy = waypoint3._y - ship._y;
      ang = Math.atan2(dwy, dwx);
      ship._x += vel * Math.cos(ang);
      ship._y += vel * Math.sin(ang);
   }
   else
   {
      this.sb.removeMovieClip();
      dwx = Moon._x - ship._x;
      dwy = Moon._y - ship._y;
      crashOnMoon();
      animateState = 3;
   }
}
function crashOnMoon()
{
   if(Math.sqrt(dwx * dwx + dwy * dwy) > 20)
   {
      vel += 0.06666666666666667;
      velA += 1;
      dwx = Moon._x - ship._x;
      dwy = Moon._y - ship._y;
      ang = Math.atan2(dwy, dwx);
      dist = Math.sqrt(dwx * dwx + dwy * dwy);
      scale = dist / dMW4;
      if(scale > 1)
      {
         scale = 1;
      }
      ship._xscale = ship._yscale = SCALE * scale;
      ship._rotation += velA;
      ship._x += vel * Math.cos(ang);
      ship._y += vel * Math.sin(ang);
   }
   else
   {
      counter = 0;
      animateState = 4;
   }
}
function crash()
{
   if(counter == 0)
   {
      fireDepth++;
      fire = this.attachMovie("Fire", "fire" + fireDepth, fireDepth);
      _loc3_ = new Color(fire);
      _loc3_.setRGB(16777215);
      fire._x = ship._x + Math.random() * 6 - 3;
      fire._y = ship._y + Math.random() * 6 - 3;
      fire._alpha = Math.random() * 50 + 50;
      fire._rotation = Math.random() * 360;
      fire.speed = Math.random() * 5 + 3;
      fire.velX = -fire.speed * Math.cos(ship.rad);
      fire.velY = -fire.speed * Math.sin(ship.rad);
      fire.damp = 0.9;
      fire._xscale = fire._yscale = 300;
      fire.onEnterFrame = function()
      {
         this._xscale = this._yscale += 10;
         this._alpha -= 2;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
         this.velX *= this.damp;
         this.velY *= this.damp;
         this._x += this.velX;
         this._y += this.velY;
      };
   }
   else if(counter < 40)
   {
   }
   else
   {
      _root.camera.scene.char.loadScene("Astrozone1", 275, 1475);
      delete ship.onEnterFrame;
   }
   counter++;
}
function flame(scale)
{
   if(!scale)
   {
      scale = 100;
   }
   for(i = 0; i < 1; i++)
   {
      fireDepth++;
      fire = attachMovie("Fire", "fire" + fireDepth, fireDepth);
      fire.swapDepths(ship);
      fire._x = ship._x + Math.random() * 6 - 3;
      fire._y = ship._y + Math.random() * 6 - 3;
      fire._xscale = fire._yscale = Math.random() * 20 + 100;
      fire._alpha = Math.random() * 50 + 50;
      fire._rotation = Math.random() * 360;
      fire.speed = Math.random() * 5 + 3;
      fire.velX = -fire.speed * Math.cos(ship.rad);
      fire.velY = -fire.speed * Math.sin(ship.rad);
      fire.damp = 0.9;
      fire._xscale = Math.random() * 20 + scale;
      fire._yscale = Math.random() * 20 + scale;
      fire.onEnterFrame = function()
      {
         this._xscale = this._yscale += 10;
         this._alpha -= 2;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
         this.velX *= this.damp;
         this.velY *= this.damp;
         this._x += this.velX;
         this._y += this.velY;
      };
   }
}
function tracePair(a, b) /*: 3 2 1 */
{
   trace("(" + a + "," + b + ")");
}
var leftLimit = -50;
var rightLimit = 1850;
var upLimit = -50;
var downLimit = 1400;
makeBackground(bgVector, this, bgBitmap, rightLimit, downLimit);
fireDepth = 10000;
SCALE = 12.5;
dMW4 = Math.sqrt(Math.pow(waypoint3._x - Moon._x, 2) + Math.pow(waypoint3._y - Moon._y, 2));
ship._x = Home._x;
ship._y = Home._y;
dwx = ship._x - waypoint1._x;
dwy = ship._y - waypoint1._y;
vel = 0.6666666666666666;
velA = 0;
ship.onEnterFrame = flyMeToTheMoon;
var animateState = 0;
var counter = 0;
