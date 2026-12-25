function init()
{
   if(_root.char.avatar.checkItem(117) || _root == _parent._parent)
   {
      base.cardBtn._visible = true;
   }
   if(_root != _parent._parent)
   {
      planets_mc.mapGuide._visible = false;
   }
   else
   {
      planets_mc.mapGuide._alpha = 10;
   }
   bitmapBackground();
   initPlanetBtns();
   initShip();
   base.setStatusLife(100);
   createSharks();
   createAsteroidBelt();
   ship.onEnterFrame = function()
   {
      if(!ship.destroyed)
      {
         fillProximityList();
         ship.moveShip();
         if(Math.random() < 0.09)
         {
            produceAsteroids(0);
         }
         spawnAlien();
         checkBlackHoles();
         checkTravelEvents();
         base.statusbar.xpos.text = Math.round(ship._x / 84);
         base.statusbar.ypos.text = Math.round(ship._y / 84);
      }
   };
   initTeleport();
   _parent._parent.bg.onPress = function()
   {
      if(!ship.destroyed)
      {
         shoot();
      }
   };
   ship.swapDepths(shipDepth);
   ship.centered._visible = true;
}
function bitmapBackground()
{
   makeBitmap(this.bgVector, this, this.bgBitmap, 8400, 8400, true, 0);
   planets_mc.swapDepths(this.getNextHighestDepth());
}
function initPlanetBtns()
{
   planets_mc.Sword.desc = ["RocketSword", 530, 540];
   planets_mc.Sword.onRelease = leaveToPlanet;
   planets_mc.Sword.onRollOver = _root.useArrow;
   planets_mc.Home.desc = ["RocketHome", 530, 540];
   planets_mc.Home.onRelease = leaveToPlanet;
   planets_mc.Home.onRollOver = _root.useArrow;
   planets_mc.Home.speed = 0.1;
   planets_mc.Home.onEnterFrame = rotatePlanet;
   planets_mc.Moon.desc = ["RocketMoon", 530, 540];
   planets_mc.Moon.onRelease = leaveToPlanet;
   planets_mc.Moon.onRollOver = _root.useArrow;
   planets_mc.Moon.rot = Math.random() * 360;
   planets_mc.Moon.onEnterFrame = rotateMoon;
   planets_mc.Moon.onEnterFrame();
   if(base.events.sharksKilled)
   {
      planets_mc.Ice.desc = ["RocketIce", 530, 540];
      planets_mc.Ice.onRelease = leaveToPlanet;
   }
   else
   {
      planets_mc.Ice.onRelease = function()
      {
         base.showStatusMessage("Unsafe to approach planet");
      };
   }
   planets_mc.Ice.onRollOver = _root.useArrow;
   planets_mc.Ice.speed = -0.1;
   planets_mc.Ice.onEnterFrame = rotatePlanet;
   planets_mc.Fire.desc = ["RocketFire", 530, 540];
   planets_mc.Fire.onRelease = leaveToPlanet;
   planets_mc.Fire.onRollOver = _root.useArrow;
   planets_mc.Fire.speed = 0.1;
   planets_mc.Fire.onEnterFrame = rotatePlanet;
   planets_mc.Jungle.desc = ["RocketJungle", 530, 540];
   planets_mc.Jungle.onRelease = leaveToPlanet;
   planets_mc.Jungle.onRollOver = _root.useArrow;
   planets_mc.Jungle.speed = 0.2;
   planets_mc.Jungle.onEnterFrame = rotatePlanet;
}
function leaveToPlanet()
{
   this.parRef = this._parent._parent;
   if(!this.parRef.ship.destroyed)
   {
      this.parRef.ship.destroyed = true;
      this.ship = this.parRef.ship;
      this.onEnterFrame = function()
      {
         dist = Math.sqrt(Math.pow(this.ship._x - this._x, 2) + Math.pow(this.ship._y - this._y, 2));
         if(dist > 10)
         {
            goalX = this._x;
            goalY = this._y;
            targetRad = Math.atan2(goalY - this.ship._y, goalX - this.ship._x);
            targetAngle = targetRad * 180 / 3.141592653589793;
            delX = this.ship._x - goalX;
            delY = this.ship._y - goalY;
            distance = Math.sqrt(delX * delX + delY * delY);
            curAngle = this.ship.rot;
            delAngle = targetAngle - curAngle;
            if(delAngle < -180)
            {
               delAngle += 360;
            }
            else if(delAngle > 180)
            {
               delAngle -= 360;
            }
            this.ship.rot = targetAngle;
            rad = this.ship.rot * 3.141592653589793 / 180;
            prevX = this.ship._x;
            prevY = this.ship._y;
            this.ship._x += 6 * Math.cos(rad);
            this.ship._y += 6 * Math.sin(rad);
            this.ship._rotation = this.ship.rot + 90;
            if(dist < this._width / 2 - 20)
            {
               scale = dist / (this._width / 2) * 60 + 40;
               this.ship._xscale = scale;
               this.ship._yscale = scale;
               flame(scale);
            }
            else
            {
               flame(100);
            }
         }
         else if(dist < 10)
         {
            _root.trc("should be exiting\r\n");
            delete this.onEnterFrame;
            this.parRef.base.camera._visible = false;
            _root.camera.scene.char.avatar.FunBrain_so.data.planet = this.destination;
            _root.camera.scene.char.exitRoom(this);
         }
      };
   }
}
function rotatePlanet()
{
   if(!ship.destroyed)
   {
      this._rotation += this.speed;
   }
}
function rotateMoon()
{
   if(!ship.destroyed)
   {
      this._x = this._parent.Home._x + 300 * Math.cos(this.rot);
      this._y = this._parent.Home._y + 300 * Math.sin(this.rot);
      this._rotation -= 0.4;
      this.rot -= 0.005;
   }
}
function initShip()
{
   ship.destroyed = false;
   ship.filters = null;
   ship.alpha = 100;
   ship._xscale = 100;
   ship._yscale = 100;
   ship.centered._visible = true;
   ship.maxVelocity = ship.centered.speed + 5;
   ship.shieldStrength = ship.centered.shield;
   trace(ship.maxVelocity);
   trace(ship.shieldStrength);
   ship._visible = true;
   base.locations.Moon.x = planets_mc.Moon._x;
   base.locations.Moon.y = planets_mc.Moon._y;
   ship._x = base.locations[base.lastLocation].x;
   ship._y = base.locations[base.lastLocation].y;
   base.initCamera();
   pShipX = ship._x;
   pShipY = ship._y;
   if(!ship.bitmap)
   {
      _loc1_ = new flash.display.BitmapData(ship.centered._width, ship.centered._height, true, 0);
      ship.createEmptyMovieClip("bitmap", ship.getNextHighestDepth());
      ship.bitmap.attachBitmap(_loc1_, ship.bitmap.getNextHighestDepth());
      ship.bitmap.draw(ship.centered, null, null, null, true);
      ship.centered._visible = false;
   }
}
function fillProximityList()
{
   delete proximityList;
   proximityList = new Array();
   var _loc7_ = ship._x;
   var _loc8_ = ship._y;
   var _loc5_ = 0;
   for(var _loc6_ in this)
   {
      _loc2_ = this[_loc6_];
      if(_loc2_.isHittable)
      {
         _loc4_ = _loc2_._x - ship._x;
         _loc3_ = _loc2_._y - ship._y;
         _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
         if(_loc5_ <= 800)
         {
            proximityList.push(_loc2_);
         }
      }
   }
}
function createSharks()
{
   if(!base.events.sharksKilled)
   {
      i = 0;
      for(i = 0; i < totalSharks; i++)
      {
         shark = this.attachMovie("shark", "shark" + i, this.getNextHighestDepth());
         shark.idType = "shark";
         shark.onHit = sharkHit;
         shark.isHittable = true;
         sharksArray[i] = shark;
         shark.r = 200;
         shark.planetX = planets_mc.Ice._x;
         shark.planetY = planets_mc.Ice._y;
         shark.curAngle = i / totalSharks * 2 * 3.141592653589793;
         shark.i = 0;
         shark.orbiting = true;
         shark._x = shark.r * Math.cos(shark.curAngle) + shark.planetX;
         shark._y = shark.r * Math.sin(shark.curAngle) + shark.planetY;
         shark._rotation = shark.curAngle * 180 / 3.141592653589793 + 90;
         shark.turn = 8;
         shark.rot = 0;
         shark.parRef = this;
         shark.blackHoleCaught = false;
         shark.onEnterFrame = function()
         {
            if(ship.destroyed)
            {
               this.maxVelocity = 0;
               this.vel = 0;
               this.speed = 0;
            }
            else
            {
               if(this.s1.hitTest(this.parRef.ship))
               {
                  shipHit(this);
               }
               if(this.killed > 0)
               {
                  this.vel = 10;
                  this.maxVelocity = 10;
                  this.speed = 1.5;
                  this.killed--;
               }
               else
               {
                  this.vel = 5;
                  this.maxVelocity = 5;
                  this.speed = 0.2;
               }
               this.curAngle += 0.025;
               if(this.orbiting == true)
               {
                  this._x = this.r * Math.cos(this.curAngle) + this.planetX;
                  this._y = this.r * Math.sin(this.curAngle) + this.planetY;
                  this._rotation = this.rot = this.curAngle * 180 / 3.141592653589793 + 90;
                  delX = ship._x - this._x;
                  delY = ship._y - this._y;
                  if(Math.sqrt(Math.pow(delX, 2) + Math.pow(delY, 2)) < 200 && !sharkFollowing && !ship.destroyed)
                  {
                     sharkFollowing = true;
                     this.orbiting = false;
                  }
               }
               else
               {
                  delX = this.parRef.ship._x - this._x;
                  delY = this.parRef.ship._y - this._y;
                  if(Math.sqrt(Math.pow(delX, 2) + Math.pow(delY, 2)) > 640 && !this.blackHoleCaught)
                  {
                     this.orbiting = true;
                     sharkFollowing = false;
                  }
                  goalX = this.parRef.ship._x;
                  goalY = this.parRef.ship._y;
                  targetRad = Math.atan2(goalY - this._y, goalX - this._x);
                  targetAngle = targetRad * 180 / 3.141592653589793;
                  delX = this._x - goalX;
                  delY = this._y - goalY;
                  distance = Math.sqrt(delX * delX + delY * delY);
                  curAngle = this._rotation;
                  delAngle = targetAngle - curAngle;
                  if(delAngle < -180)
                  {
                     delAngle += 360;
                  }
                  else if(delAngle > 180)
                  {
                     delAngle -= 360;
                  }
                  if(distance >= 25)
                  {
                     if(Math.abs(delAngle) < this.turn)
                     {
                        this.rot = targetAngle;
                     }
                     else if(delAngle < 0)
                     {
                        this.rot -= this.turn;
                     }
                     else
                     {
                        this.rot += this.turn;
                     }
                  }
                  rad = this.rot * 3.141592653589793 / 180;
                  this._x += this.vel * Math.cos(rad);
                  this._y += this.vel * Math.sin(rad);
                  this._rotation = this.rot;
               }
            }
         };
      }
   }
}
function createAsteroidBelt()
{
   asteroidArray = new Array();
   for(i = 0; i < 200; i++)
   {
      mc = produceAsteroids();
      rand = Math.random();
      mc._x += rand * dx;
      mc._y += rand * dy;
   }
}
function produceAsteroids()
{
   if(Math.round(Math.random()))
   {
      x1 = 5400 * Math.random();
      y1 = 8400;
      x2 = 0;
      y2 = 5400 * Math.random() + 3000;
   }
   else
   {
      x1 = 0;
      y1 = 5400 * Math.random() + 3000;
      x2 = 5400 * Math.random();
      y2 = 8400;
   }
   maxV = 4 * Math.random() + 1;
   dx = x2 - x1;
   dy = y2 - y1;
   d = Math.sqrt(dx * dx + dy * dy);
   vx = maxV * dx / d;
   vy = maxV * dy / d;
   scale = 50 * Math.random() + 50;
   depth = this.getNextHighestDepth();
   var _loc2_ = this.attachMovie("asteroid", "asteroid" + depth, depth, {_x: x1, _y: y1});
   _loc2_.idType = "asteroid_big";
   _loc2_.onHit = asteroidHit;
   _loc2_.isHittable = true;
   _loc2_.iteration = 1;
   _loc2_.parRef = this;
   _loc2_._xscale = scale;
   _loc2_._yscale = scale;
   _loc2_.gotoAndStop(Math.ceil(Math.random() * _loc2_._totalframes));
   _loc2_.vx = vx;
   _loc2_.vy = vy;
   _loc2_.dist = d;
   _loc2_.dy = dy;
   _loc2_.dx = dx;
   _loc2_._rotation = Math.random() * 90;
   _loc2_.aVel = Math.random() * 4 - 2;
   totalAsteroids++;
   _loc2_.onEnterFrame = function()
   {
      if(!ship.destroyed)
      {
         this._rotation += this.aVel;
         this._y += this.vy;
         this._x += this.vx;
         if(this._x < -100 || this._y > 8500)
         {
            this.removeMovieClip();
         }
         if(this.hit_area.hitTest(this.parRef.ship.centered.hit_area))
         {
            if(!ship.destroyed)
            {
               shipHit(this);
               this.onHit(this);
            }
         }
      }
   };
   return _loc2_;
}
function spawnAlien()
{
   if(alienSpawned < 2)
   {
      if(ship._y < 2600)
      {
         if(Math.random() < 0.006)
         {
            alienSpawned++;
            depth = this.getNextHighestDepth();
            alien_mc = this.attachMovie("alien", "alien" + depth, depth);
            alien_mc.gotoAndStop(Math.ceil(Math.random() * alien_mc._totalframes));
            alien_mc.idType = "alien";
            alien_mc.life = 3;
            alien_mc.onHit = alienHit;
            alien_mc.isHittable = true;
            xOffset = Math.pow(-1, Math.floor(Math.random() * 2)) * (Math.random() * 100 + 300);
            yOffset = Math.pow(-1, Math.floor(Math.random() * 2)) * (Math.random() * 100 + 300);
            alien_mc._x = ship._x + xOffset;
            alien_mc._y = ship._y + yOffset;
            alien_mc.readyToFire._visible = false;
            alien_mc.Mode = CHASE;
            alien_mc.attackVel = 2;
            alien_mc.chaseVel = 9;
            alien_mc.maxAccel = 0.3;
            alien_mc.curVelX = 0;
            alien_mc.curVelY = 0;
            alien_mc.inRange = 0;
            alien_mc.turn = 4;
            alien_mc.attackTurn = 2;
            alien_mc.rot = 0;
            alien_mc.distFlightGoal = 0;
            alien_mc.flightGoalX = 0;
            alien_mc.flightGoalY = 0;
            alien_mc.parRef = this;
            alien_mc.onEnterFrame = function()
            {
               if(!ship.destroyed)
               {
                  delX = this.parRef.ship._x - this._x;
                  delY = this.parRef.ship._y - this._y;
                  distance = Math.sqrt(delX * delX + delY * delY);
                  if(Math.random() < 0.05)
                  {
                     alien_shoot(this);
                  }
                  if(this.Mode == CHASE)
                  {
                     if(distance < 350)
                     {
                        this.inRange++;
                        this.inRange = 0;
                        this.distFlightGoal = 0;
                        this.Mode = ATTACK;
                        this.readyToFire._visible = true;
                     }
                     else
                     {
                        this.inRange = 0;
                     }
                     prevAngle = Math.atan2(this.flightGoalY - this._y, this.flightGoalX - this._x) * 180 / 3.141592653589793;
                     this.flightGoalX = this.parRef.ship._x;
                     this.flightGoalY = this.parRef.ship._y;
                     this.distFlightGoal = Math.sqrt(Math.pow(this.flightGoalX - this._x, 2) + Math.pow(this.flightGoalY - this._y, 2));
                     flightRad = Math.atan2(this.flightGoalY - this._y, this.flightGoalX - this._x);
                     flightAngle = flightRad * 180 / 3.141592653589793;
                     curAngle = this._rotation;
                     delAngle = flightAngle - curAngle;
                     if(delAngle < -180)
                     {
                        delAngle += 360;
                     }
                     else if(delAngle > 180)
                     {
                        delAngle -= 360;
                     }
                     if(this.distFlightGoal > 25)
                     {
                        if(Math.abs(delAngle) < this.turn)
                        {
                           this.rot = flightAngle;
                        }
                        else if(delAngle < 0)
                        {
                           this.rot -= this.turn;
                        }
                        else
                        {
                           this.rot += this.turn;
                        }
                     }
                     rad = this.rot * 3.141592653589793 / 180;
                     this._rotation = this.rot;
                     goalVelX = this.chaseVel * Math.cos(rad);
                     goalVelY = this.chaseVel * Math.sin(rad);
                     if(Math.abs(goalVelX - this.curVelX) > this.maxAccel)
                     {
                        if(goalVelX - this.curVelX < 0)
                        {
                           this.curVelX -= this.maxAccel;
                        }
                        else
                        {
                           this.curVelX += this.maxAccel;
                        }
                     }
                     else
                     {
                        this.curVelX = goalVelX;
                     }
                     if(Math.abs(goalVelY - this.curVelY) > this.maxAccel)
                     {
                        if(goalVelY - this.curVelY < 0)
                        {
                           this.curVelY -= this.maxAccel;
                        }
                        else
                        {
                           this.curVelY += this.maxAccel;
                        }
                     }
                     else
                     {
                        this.curVelY = goalVelY;
                     }
                     if(ship._y < 2600)
                     {
                        this._x += this.curVelX;
                        this._y += this.curVelY;
                     }
                  }
                  else if(this.Mode == ATTACK)
                  {
                     if(distance > 350)
                     {
                        this.Mode = CHASE;
                        this.readyToFire._visible = false;
                     }
                     if(this.distFlightGoal < 10)
                     {
                        xOffset = Math.pow(-1, Math.floor(Math.random() * 2)) * (Math.random() * 100 + 200);
                        yOffset = Math.pow(-1, Math.floor(Math.random() * 2)) * (Math.random() * 100 + 200);
                        this.flightGoalX = this.parRef.ship._x + xOffset;
                        this.flightGoalY = this.parRef.ship._y + yOffset;
                     }
                     this.distFlightGoal = Math.sqrt(Math.pow(this.flightGoalX - this._x, 2) + Math.pow(this.flightGoalY - this._y, 2));
                     flightRad = Math.atan2(this.flightGoalY - this._y, this.flightGoalX - this._x);
                     flightAngle = flightRad * 180 / 3.141592653589793;
                     delAngle = flightAngle;
                     if(delAngle < -180)
                     {
                        delAngle += 360;
                     }
                     else if(delAngle > 180)
                     {
                        delAngle -= 360;
                     }
                     rot = flightAngle;
                     rad = rot * 3.141592653589793 / 180;
                     goalVelX = this.attackVel * Math.cos(rad);
                     goalVelY = this.attackVel * Math.sin(rad);
                     if(Math.abs(goalVelX - this.curVelX) > this.maxAccel)
                     {
                        if(goalVelX - this.curVelX < 0)
                        {
                           this.curVelX -= this.maxAccel;
                        }
                        else
                        {
                           this.curVelX += this.maxAccel;
                        }
                     }
                     else
                     {
                        this.curVelX = goalVelX;
                     }
                     if(Math.abs(goalVelY - this.curVelY) > this.maxAccel)
                     {
                        if(goalVelY - this.curVelY < 0)
                        {
                           this.curVelY -= this.maxAccel;
                        }
                        else
                        {
                           this.curVelY += this.maxAccel;
                        }
                     }
                     else
                     {
                        this.curVelY = goalVelY;
                     }
                     if(ship._y < 2600)
                     {
                        this._x += this.curVelX;
                        this._y += this.curVelY;
                     }
                     fireGoalX = this.parRef.ship._x;
                     fireGoalY = this.parRef.ship._y;
                     this.distFireGoal = Math.sqrt(fireGoalX * fireGoalX + fireGoalY * fireGoalY);
                     fireRad = Math.atan2(fireGoalY - this._y, fireGoalX - this._x);
                     fireAngle = fireRad * 180 / 3.141592653589793;
                     curAngle = this._rotation;
                     delAngle = fireAngle - curAngle;
                     if(delAngle < -180)
                     {
                        delAngle += 360;
                     }
                     else if(delAngle > 180)
                     {
                        delAngle -= 360;
                     }
                     if(Math.random() * 30 < 1)
                     {
                        this.canTurn = !this.canTurn;
                     }
                     if(this.distFireGoal > 25 && this.canTurn)
                     {
                        if(Math.abs(delAngle) < this.attackTurn)
                        {
                           this.rot = fireAngle;
                        }
                        else if(delAngle < 0)
                        {
                           this.rot -= this.attackTurn;
                        }
                        else
                        {
                           this.rot += this.attackTurn;
                        }
                     }
                     rad = this.rot * 3.141592653589793 / 180;
                     this._rotation = this.rot;
                  }
               }
            };
         }
      }
   }
}
function checkBlackHoles()
{
   bh = planets_mc.blackhole;
   delX = bh._x - ship._x;
   delY = bh._y - ship._y;
   dist = Math.sqrt(delX * delX + delY * delY);
   if(dist < 800 && dist > 30)
   {
      if(dist < 200)
      {
         ship._xscale = (dist - 30) / 170 * 100;
         ship._yscale = (dist - 30) / 170 * 100;
      }
      pullToward(bh, ship, delX, delY, 500000);
   }
   else if(dist <= 30)
   {
      if(!ship.destroyed)
      {
         base.changeStatusLife(-100);
         base.showStatusMessage("Sucked into a black hole!");
         shipDestroyed();
      }
   }
   delX = bh._x - alien_mc._x;
   delY = bh._y - alien_mc._y;
   dist = Math.sqrt(delX * delX + delY * delY);
   if(dist < 800 && dist > 30)
   {
      if(dist < 200)
      {
         alien_mc._xscale = (dist - 30) / 170 * 100;
         alien_mc._yscale = (dist - 30) / 170 * 100;
      }
      pullToward(bh, alien_mc, delX, delY, 500000);
   }
   else if(dist <= 30)
   {
      alien_mc.removeMovieClip();
   }
   for(j = 0; j < sharksArray.length; j++)
   {
      shark = sharksArray[j];
      delX = bh._x - shark._x;
      delY = bh._y - shark._y;
      dist = Math.sqrt(delX * delX + delY * delY);
      if(dist < 800 && dist > 30)
      {
         if(dist < 200)
         {
            shark.blackHoleCaught = true;
            shark._xscale = (dist - 30) / 170 * 100;
            shark._yscale = (dist - 30) / 170 * 100;
         }
         pullToward(bh, shark, delX, delY, 500000);
      }
      else if(dist <= 30)
      {
         totalSharks--;
         if(totalSharks == 0)
         {
            base.events.sharksKilled = true;
            _root.char.avatar.completeEvent("killedSharks");
            initPlanetBtns();
            base.showStatusMessage("All space sharks destroyed");
         }
         else
         {
            base.showStatusMessage("Space shark eliminated, " + totalSharks + " to go");
         }
         sharksArray[j].removeMovieClip();
         sharksArray.splice(j, 1);
         sharkFollowing = false;
      }
   }
}
function pullToward(dest, obj, delX, delY, intensity, max) /*: 7 3 1 5 4 6 2 */
{
   dist = Math.sqrt(delX * delX + delY * delY);
   angle = -Math.atan(delY / delX);
   gravity = intensity / (dist * dist);
   grav_x = gravity * Math.cos(angle);
   grav_y = gravity * Math.sin(angle);
   if(max == undefined)
   {
      max = 30;
   }
   if(grav_x > max)
   {
      grav_x = max;
   }
   if(grav_x < -max)
   {
      grav_x = -max;
   }
   if(grav_y > max)
   {
      grav_y = max;
   }
   if(grav_y < -max)
   {
      grav_y = -max;
   }
   if(obj._x > dest._x && obj._y < bh._y)
   {
      obj._x -= grav_x;
      obj._y += grav_y;
   }
   if(obj._x > dest._x && obj._y > dest._y)
   {
      obj._x -= grav_x;
      obj._y += grav_y;
   }
   if(obj._x < dest._x && obj._y < dest._y)
   {
      obj._x += grav_x;
      obj._y -= grav_y;
   }
   if(obj._x < dest._x && obj._y > dest._y)
   {
      obj._x += grav_x;
      obj._y -= grav_y;
   }
}
function checkTravelEvents()
{
   lastEventCheck++;
   if(lastEventCheck > 10)
   {
      lastEventCheck = 0;
      shipX = ship._x;
      shipY = ship._y;
      if(shipY < 2600 && pShipY >= 2600)
      {
         base.showStatusMessage("Entering alien inhabited space", 1.5);
      }
      if(shipY > 2600 && pShipY <= 2600)
      {
         base.showStatusMessage("Leaving alien inhabited space", 1.5);
      }
      if(!base.events.sharksKilled)
      {
         targX = planets_mc.Ice._x;
         targY = planets_mc.Ice._y;
         dist = Math.sqrt((shipX - targX) * (shipX - targX) + (shipY - targY) * (shipY - targY));
         pdist = Math.sqrt((pShipX - targX) * (pShipX - targX) + (pShipY - targY) * (pShipY - targY));
         if(dist < 1200 && pdist >= 1200)
         {
            base.showStatusMessage("Warning - space sharks ahead", 1.5);
         }
      }
      targX = planets_mc.blackhole._x;
      targY = planets_mc.blackhole._y;
      dist = Math.sqrt((shipX - targX) * (shipX - targX) + (shipY - targY) * (shipY - targY));
      pdist = Math.sqrt((pShipX - targX) * (pShipX - targX) + (pShipY - targY) * (pShipY - targY));
      if(dist < 1400 && pdist >= 1400)
      {
         base.showStatusMessage("Warning - approaching black hole");
      }
      if(shipY > shipX + 3000 && pShipY <= pShipX + 3000)
      {
         base.showStatusMessage("Approaching asteroid belt");
      }
      pShipX = shipX;
      pShipY = shipY;
   }
   targX = planets_mc.Moon._x;
   targY = planets_mc.Moon._y;
   dist = Math.sqrt((shipX - targX) * (shipX - targX) + (shipY - targY) * (shipY - targY));
   if(dist < 100 && base.statusbar.life.circle._rotation < 0)
   {
      base.changeStatusLife(8);
      base.showStatusMessage("Shields charging");
      ship.filters = [glow_charge];
   }
   else if(dist < 400)
   {
      ship.filters = null;
   }
}
function initTeleport()
{
   base.statusbar.teleport_btn.onRelease = function()
   {
      if(!ship.destroyed)
      {
         teleport("home");
      }
   };
   base.statusbar.teleport_btn.onRollOver = function()
   {
      if(!ship.destroyed)
      {
         transportRollover = true;
         _root.useArrow();
      }
   };
   base.statusbar.teleport_btn.onRollOut = function()
   {
      if(!ship.destroyed)
      {
         transportRollover = false;
      }
   };
}
function teleport() /*: 6 */
{
   base.statusbar.teleport_btn.enabled = false;
   transportRollover = false;
   var _loc3_ = new flash.filters.GlowFilter(16777215, 0.75, 1, 10, 10, 5, false, false);
   var _loc2_ = new flash.filters.GlowFilter(16777215, 0, 1, 10, 10, 5, true, false);
   depth = this.getNextHighestDepth();
   timer = this.createEmptyMovieClip("timer" + depth, depth);
   timer.Par = this;
   timer.i = 0;
   timer.glow = _loc3_;
   timer.inside = _loc2_;
   timer.ship = ship;
   timer.onEnterFrame = function() /*: 4 */
   {
      if(this.i == 0)
      {
         depth = this.Par.getNextHighestDepth();
         this.warp = this.Par.attachMovie("WarpAnimation", "WarpAnimation" + depth, depth, {_x: this.ship._x, _y: this.ship._y});
         this.ship.destroyed = true;
      }
      else if(this.i > 0 && this.i < 6)
      {
         this.ship._xscale = this.ship._yscale -= 15;
         this.glow.blurY = this.glow.blurX += 13;
         this.glow.strength += 0.3;
         this.inside.alpha += 0.16;
         this.ship.filters = [this.glow, this.inside];
      }
      else if(this.i == 19)
      {
         this.warp.removeMovieClip();
         this.warp = null;
         this.ship._x = this.Par.planets_mc.Moon._x;
         this.ship._y = this.Par.planets_mc.Moon._y;
         this.Par.base.panMax = 8400;
         this.ship.filters = [this.glow, this.inside];
      }
      else if(this.i > 19 && this.i < 28)
      {
         this.ship._x = this.Par.planets_mc.Moon._x;
         this.ship._y = this.Par.planets_mc.Moon._y;
      }
      else if(this.i == 29)
      {
         depth = this.Par.getNextHighestDepth();
         this.warp = this.Par.attachMovie("WarpAnimation", "WarpAnimation" + depth, depth, {_x: this.ship._x, _y: this.ship._y});
      }
      else if(this.i > 30 && this.i < 48)
      {
         this.ship._xscale = this.ship._yscale += 15;
         if(this.ship._xscale >= 100)
         {
            this.ship._xscale = this.ship._yscale = 100;
         }
         this.glow.blurY = this.glow.blurX -= 13;
         this.glow.strength -= 0.3;
         this.inside.alpha -= 0.16;
         this.ship.filters = [this.glow, this.inside];
      }
      else if(this.i >= 48)
      {
         this.Par.base.panMax = 50;
         this.warp.removeMovieClip();
         this.warp = null;
         this.ship.destroyed = false;
         this.ship.filters = null;
         this.Par.base.statusbar.teleport_btn.enabled = true;
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
      this.i++;
   };
}
function shoot() /*: 4 */
{
   fireDepth++;
   shot = attachMovie("Shot", "shot" + fireDepth, fireDepth);
   shot.coordinates = new Object();
   shot.rad = 3.141592653589793 * (ship._rotation - 90) / 180;
   shot._x = ship._x + Math.random() * 6 - 3 + 15 * Math.cos(shot.rad);
   shot._y = ship._y + Math.random() * 6 - 3 + 15 * Math.sin(shot.rad);
   shot.velX = (10 + ship.speed * 0.75) * Math.cos(shot.rad);
   shot.velY = (10 + ship.speed * 0.75) * Math.sin(shot.rad);
   shot.t = 0;
   shot.s = 0;
   shot.life = 0;
   shot.parRef = this;
   shot.onEnterFrame = function()
   {
      if(!ship.destroyed)
      {
         this._x += this.velX;
         this._y += this.velY;
         this.life++;
         if(this.life > 150)
         {
            this.removeMovieClip();
         }
         this.coordinates.x = 0;
         this.coordinates.y = 0;
         this.localToGlobal(this.coordinates);
         for(var _loc3_ in this.parRef.proximityList)
         {
            _loc2_ = this.parRef.proximityList[_loc3_];
            if(_loc2_.hitTest(this.coordinates.x, this.coordinates.y, true))
            {
               if(!_loc2_.onHit(_loc2_, this))
               {
                  this.removeMovieClip();
               }
            }
         }
      }
   };
}
function alien_shoot(alien)
{
   if(!ship.destroyed)
   {
      fireDepth++;
      shot = attachMovie("alien_shot", "shot" + fireDepth, fireDepth);
      shot.idType = "alien_shot";
      shot.coordinates = new Object();
      shot.rad = 3.141592653589793 * alien._rotation / 180;
      shot._x = alien._x + Math.random() * 6 - 3 + 15 * Math.cos(shot.rad);
      shot._y = alien._y + Math.random() * 6 - 3 + 15 * Math.sin(shot.rad);
      shot.velX = 12 * Math.cos(shot.rad);
      shot.velY = 12 * Math.sin(shot.rad);
      shot.t = 100;
      shot.life = 0;
      shot.onEnterFrame = function()
      {
         if(!ship.destroyed)
         {
            this.life++;
            this._x += this.velX;
            this._y += this.velY;
            this.t -= 0.7;
            this._xscale = this._yscale = this.t;
            if(this.life > 100)
            {
               this.removeMovieClip();
            }
            this.coordinates.x = 0;
            this.coordinates.y = 0;
            this.localToGlobal(this.coordinates);
            if(ship.hitTest(this.coordinates.x, this.coordinates.y, true))
            {
               shipHit(this);
               this.removeMovieClip();
            }
         }
      };
   }
}
function asteroidHit(which)
{
   explosion(8545863, which._x, which._y, which._width, 20 / (which.iteration * 2), 30);
   if(which.iteration < 2)
   {
      for(_loc3_ = 0; _loc3_ < 3; _loc3_++)
      {
         xStart = which._x;
         yStart = which._y;
         depth = this._parent.getNextHighestDepth();
         newAsteroid = this._parent.attachMovie("asteroid", "asteroid" + depth, depth, {_x: xStart, _y: yStart});
         newAsteroid.idType = "asteroid_small";
         newAsteroid.onHit = asteroidHit;
         newAsteroid.isHittable = true;
         newAsteroid.iteration = this.iteration + 1;
         newAsteroid.gotoAndStop(Math.ceil(Math.random() * newAsteroid._totalframes));
         newAsteroid.xVel = Math.pow(-1, Math.round(Math.random())) * (Math.random() * 4 + 2);
         newAsteroid.yVel = Math.pow(-1, Math.round(Math.random())) * (Math.random() * 4 + 2);
         newAsteroid._rotation = Math.random() * 90;
         newAsteroid.aVel = Math.random() * 4 - 2;
         newAsteroid.life = 200;
         scale = which._xscale / Math.pow(2, newAsteroid.iteration);
         newAsteroid._xscale = scale;
         newAsteroid._yscale = scale;
         newAsteroid.parRef = this._parent;
         newAsteroid.onEnterFrame = function()
         {
            if(!ship.destroyed)
            {
               this._rotation += this.aVel;
               this._x -= this.xVel;
               this._y -= this.yVel;
               this.life--;
               if(this.life <= 0)
               {
                  this.removeMovieClip();
               }
               if(this.hitTest(this.parRef.ship))
               {
                  shipHit(this);
                  this.onHit(this);
               }
            }
         };
      }
   }
   which.removeMovieClip();
}
function sharkHit(which, byWhat)
{
   shark = which;
   vel = Math.sqrt(byWhat.velX * byWhat.velX + byWhat.velY * byWhat.velY);
   ang = Math.random() * 2 * 3.141592653589793;
   byWhat.velX = vel * Math.cos(ang);
   byWhat.velY = vel * Math.sin(ang);
   shark.orbiting = false;
   return true;
}
function alienHit(which)
{
   flashShields(which);
   which.life--;
   if(which.life <= 0)
   {
      explosion(5417177, which._x, which._y, which._width, 40, 50);
      which.removeMovieClip();
      alienSpawned--;
   }
}
function shipHit(byWhat)
{
   flashShields(ship);
   switch(byWhat.idType)
   {
      case "asteroid_big":
         base.shakeScreen(5);
         base.changeStatusLife(-byWhat._xscale / ship.shieldStrength);
         base.showStatusMessage("Hit by asteroid!");
         break;
      case "asteroid_small":
         base.shakeScreen(3);
         base.changeStatusLife(-byWhat._xscale / ship.shieldStrength);
         base.showStatusMessage("Hit by asteroid!");
         break;
      case "alien_shot":
         base.shakeScreen(4);
         base.changeStatusLife((0 - byWhat._xscale / 2) / ship.shieldStrength);
         base.showStatusMessage("Shot by alien!");
         break;
      case "shark":
         base.shakeScreen(20, 5);
         byWhat.killed = 3;
         base.changeStatusLife(-100);
         base.showStatusMessage("Chomped by a space shark!");
         break;
   }
}
function explosion(color, X, Y, size, concentration, duration) /*: 9 5 8 7 4 6 2 */
{
   for(i = 0; i < concentration; i++)
   {
      depth = this.getNextHighestDepth();
      particle = this.attachMovie("particle", "particle" + depth, depth);
      _loc3_ = new Color(particle);
      _loc3_.setRGB(color);
      particle.pixelRef = bitmapPixel;
      particle.trajectory = Math.random() * 3.141592653589793 * 2;
      particle._x = X + Math.random() * size / 2 * Math.cos(particle.trajectory);
      particle._y = Y + Math.random() * size / 2 * Math.sin(particle.trajectory);
      particle._rotation = Math.random() * 360;
      particle._yscale = particle._xscale = Math.random() * 125;
      particle.xDiminish = particle._xscale * 0.95 / duration;
      particle.yDiminish = particle._yscale * 0.95 / duration;
      particle.life = duration;
      particle.onEnterFrame = function()
      {
         if(!ship.destroyed)
         {
            this._x += Math.cos(this.trajectory);
            this._y += Math.sin(this.trajectory);
            this._xscale -= this.xDiminish;
            this._yscale -= this.yDiminish;
            this.life--;
            if(this.life <= 0)
            {
               delete this.onEnterFrame;
               this.removeMovieClip();
            }
         }
      };
   }
   source_mc.bitmapPixel.dispose();
   source_mc.removeMovieClip();
}
function flashShields(what)
{
   depth = this.getNextHighestDepth();
   shieldFlicker = this.createEmptyMovieClip("timer" + depth, depth);
   shieldFlicker.i = 0;
   shieldFlicker.glows = [glow_inner, glow_mask, glow_outer];
   shieldFlicker.ship = what;
   shieldFlicker.parRef = this;
   shieldFlicker.onEnterFrame = function()
   {
      if(!ship.destroyed)
      {
         this.i++;
         if(this.i > 6)
         {
            this.ship.filters = null;
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
         else if(this.i > 5)
         {
            this.ship.filters = this.glows;
         }
         else if(this.i > 4)
         {
            this.ship.filters = null;
         }
         else if(this.i > 3)
         {
            this.ship.filters = this.glows;
         }
         else if(this.i > 2)
         {
            this.ship.filters = this.glows;
         }
         else if(this.i > 1)
         {
            this.ship.filters = null;
         }
         else if(this.i > 0)
         {
            this.ship.filters = this.glows;
         }
      }
   };
}
function shipDestroyed()
{
   if(!ship.destroyed)
   {
      ship.destroyed = true;
      newClip = this.createEmptyMovieClip("timerClip", this.getNextHighestDepth());
      newClip.parRef = this;
      newClip.timer = 5;
      newClip.onEnterFrame = function()
      {
         this.timer--;
         if(this.timer <= 0)
         {
            this.parRef.base.showPopup("\nShields Depleted\nAuto-Transporter Engaged");
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
      };
   }
}
function flame(scale)
{
   if(!scale)
   {
      scale = 100;
   }
   fireDepth++;
   fire = attachMovie("Fire", "fire" + fireDepth, fireDepth);
   fire._x = ship._x + Math.random() * 6 - 3;
   fire._y = ship._y + Math.random() * 6 - 3;
   fire._xscale = fire._yscale = Math.random() * 20 + 100;
   fire._alpha = Math.random() * 50 + 50;
   fire._rotation = Math.random() * 360;
   fire.speed = Math.random() * 5 + 3;
   fire.velX = -fire.speed * Math.cos(ship.rad);
   fire.velY = -fire.speed * Math.sin(ship.rad);
   fire.damp = 0.9;
   fire._xscale = scale;
   fire._yscale = scale;
   fire.onEnterFrame = function()
   {
      if(!ship.destroyed)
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
      }
   };
}
function makeBitmap(source_mc, base, cont, mc_width, mc_height, transparent, fill, smooth) /*: 15 9 3 4 14 13 10 11 8 */
{
   if(!smooth)
   {
      smooth = false;
   }
   var _loc12_ = Math.ceil(mc_width / 2800);
   var _loc7_ = Math.ceil(mc_height / 2800);
   var _loc5_ = Math.ceil(mc_width / _loc12_);
   var _loc6_ = Math.ceil(mc_height / _loc7_);
   for(var _loc2_ = 0; _loc2_ < _loc12_; _loc2_++)
   {
      for(_loc1_ = 0; _loc1_ < _loc7_; _loc1_++)
      {
         base["tm" + _loc2_ + "" + _loc1_] = new flash.geom.Matrix();
         base["bm" + _loc2_ + "" + _loc1_] = new flash.display.BitmapData(_loc5_, _loc6_, transparent, fill);
         base["mc" + _loc2_ + "" + _loc1_] = cont.createEmptyMovieClip("mc" + _loc2_ + "" + _loc1_, cont.getNextHighestDepth());
         cont["mc" + _loc2_ + "" + _loc1_].attachBitmap(base["bm" + _loc2_ + "" + _loc1_], cont.getNextHighestDepth());
         base["tm" + _loc2_ + "" + _loc1_].translate(0 - _loc2_ * _loc5_, 0 - _loc1_ * _loc6_);
         base["bm" + _loc2_ + "" + _loc1_].draw(source_mc, base["tm" + _loc2_ + "" + _loc1_], null, null, null, smooth);
         cont["mc" + _loc2_ + "" + _loc1_]._x = _loc2_ * _loc5_ - _loc2_;
         cont["mc" + _loc2_ + "" + _loc1_]._y = _loc1_ * _loc6_ - _loc1_;
      }
   }
   source_mc._visible = false;
}
function tracePair(a, b) /*: 3 2 1 */
{
   trace("(" + a + "," + b + ")");
}
var NUMSTARS = 7000;
var totalSharks = 3;
var sharksArray = new Array();
var sharkFollowing = false;
var transportRollover = false;
var proximityList;
var ATTACK = 0;
var CHASE = 1;
var alien_mc;
var alienDestroyed = 0;
var alienSpawned = 0;
var lastEventCheck = 0;
var lastEventFire = 0;
var pShipX;
var pShipY;
var leftLimit = -100;
var rightLimit = 8300;
var upLimit = -100;
var downLimit = 8300;
var bgDepth = 0;
var starDepth = 10;
var fireDepth = 10000;
var shipDepth = 900000;
var w = 8400;
var h = 8400;
var base = _parent._parent;
var bitmapFire = new flash.display.BitmapData(4, 4, false, 4294953984.0);
var asteroidArray;
var glow_outer = new flash.filters.GlowFilter(39423, 0.5, 10, 10, 10, 1, false, false);
var glow_mask = new flash.filters.GlowFilter(0, 0.5, 10, 10, 8, 5, false, false);
var glow_inner = new flash.filters.GlowFilter(16711680, 0.5, 10, 10, 8, 5, true, false);
var glow_charge = new flash.filters.GlowFilter(52224, 0.5, 10, 10, 10, 1, false, false);
