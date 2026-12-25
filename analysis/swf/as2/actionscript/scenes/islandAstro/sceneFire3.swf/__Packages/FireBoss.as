class FireBoss
{
   var A;
   var _alpha;
   var _rotation;
   var _visible;
   var _x;
   var _xscale;
   var _y;
   var _yscale;
   var active;
   var attachMovie;
   var base;
   var body;
   var client;
   var control;
   var curState;
   var fsm_map;
   var gear1;
   var gear2;
   var hittable;
   var i;
   var id;
   var jaw;
   var jawID;
   var lever;
   var life;
   var mc;
   var onEnterFrame;
   var proc_map;
   var removeMovieClip;
   var savex;
   var spout;
   var t;
   var transform;
   var vx;
   static var MAX_LIFE = 3;
   static var MOVE = 0;
   static var FIRE = 1;
   static var HORN = 2;
   static var TAIL = 3;
   static var JUMP = 4;
   static var WAIT = 5;
   static var DIE = 6;
   static var FROZEN = 7;
   static var JAW_MIN = -35;
   static var JAW_MAX = 10;
   static var LEVER_MIN = -72;
   static var MAX_STATES = 7;
   static var DAMPEN = 0.9;
   function FireBoss(clip, user)
   {
      this.initFSM();
      this.initProcs();
      this.client = user;
      this.mc = clip;
      this.mc.vx = 0;
      this.mc.vy = 0;
      this.mc.control = this;
      this.lever = this.mc.lever;
      this.lever._rotation = LEVER_MIN;
      this.jaw = this.mc.body.jaw;
      this.jaw._rotation = JAW_MIN;
      this.jawID = -1;
      this.mc.body.mouthHeat.savex = this.mc.body.mouthHeat._x;
      this.mc.body.mouthHeat._x -= 100;
      this.active = true;
      this.hittable = false;
      this.life = MAX_LIFE;
      this.doSmoke(this.mc.body.nose1._x,this.mc.body.nose1._y,1);
      this.doSmoke(this.mc.body.nose2._x,this.mc.body.nose2._y,2);
      this.doState(MOVE);
   }
   function stopBoss()
   {
      delete this.mc.onEnterFrame;
      this.curState = DIE;
      this.active = false;
      this.hittable = false;
      if(this.jawID != -1)
      {
         clearInterval(this.jawID);
         this.jawID = -1;
      }
   }
   function doState(s)
   {
      this.curState = s;
      this[this.proc_map[s]]();
   }
   function initProcs()
   {
      this.proc_map = ["doMove","openMouth","doHorn","doTail","doJump","doWait","destruct"];
   }
   function initFSM()
   {
      var _loc2_;
      this.fsm_map = new Array(MAX_STATES);
      var _loc0_;
      _loc2_ = this.fsm_map[JUMP] = new Array();
      _loc2_[WAIT] = 100;
      _loc2_ = this.fsm_map[MOVE] = new Array();
      _loc2_[WAIT] = 100;
      _loc2_ = this.fsm_map[FIRE] = new Array();
      _loc2_[MOVE] = 100;
   }
   function doHit()
   {
      this.hittable = false;
      this.life--;
      delete this.mc.onEnterFrame;
      this.getMad();
      if(this.life <= 0)
      {
         this.curState = DIE;
      }
      else
      {
         this.curState = JUMP;
      }
   }
   function nextState()
   {
      var _loc3_ = this.fsm_map[this.curState];
      var _loc5_ = _loc3_.length;
      var _loc6_ = 100 * Math.random();
      var _loc4_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_] != null)
         {
            _loc4_ += _loc3_[_loc2_];
            if(_loc6_ < _loc4_)
            {
               this.curState = _loc2_;
               break;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      this[this.proc_map[this.curState]]();
   }
   function doTail()
   {
      var _loc3_ = this.mc._x + this.mc.body._x + this.mc.body.orb._x;
      var _loc2_ = this.mc._y + this.mc.body._y + this.mc.body.orb._y;
      this.client.doOrb(_loc3_,_loc2_);
      this.mc.body.orb._visible = false;
   }
   function orbDone()
   {
      this.mc.body.orb._visible = true;
      var _loc2_ = this.client.getChar();
      if(this.curState != TAIL)
      {
         return undefined;
      }
      if(_loc2_.currentHit == null && _loc2_.currentSpecialHit == null && _loc2_._x < this.mc._x)
      {
         this.doState(TAIL);
      }
      else
      {
         this.doState(MOVE);
      }
   }
   function doJump()
   {
      this.client.shakeRoom();
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         t += 0.1;
         this.body._y = 50 * Math.sin(1.5 * t);
         if(this.body._y < 0)
         {
            this.base._y = this.body._y / 2;
         }
         else
         {
            this.control.client.shakeRoom();
            this.base._y = 0;
         }
         this.lever._y = this.base._y;
         if(t >= 12.566370614359172)
         {
            delete this.onEnterFrame;
            this.control.nextState();
         }
      };
   }
   function doFire()
   {
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         var _loc3_;
         var _loc2_;
         if(t++ % 30 == 0)
         {
            _loc3_ = this._x + this.spout._x + 4 * Math.random() - 2;
            _loc2_ = this._y + this.spout._y + 4 * Math.random() - 2;
            this.control.client.doFireball(_loc3_,_loc2_);
         }
         if(t > 120)
         {
            delete this.onEnterFrame;
            this.control.closeMouth(3);
            this.control.nextState();
         }
      };
   }
   function pullLever()
   {
      if(this.jaw._rotation > JAW_MIN)
      {
         this.client.cantPull();
         return undefined;
      }
      this.curState = FROZEN;
      delete this.mc.onEnterFrame;
      this.active = false;
      this.doReset();
      this.stopSmoke();
      this.jawID = setInterval(this,"moveJaw",300);
      this.client.doPull();
   }
   function unpause()
   {
      this.hittable = false;
      this.active = true;
      this.closeMouth(10);
      this.doSmoke(this.mc.body.nose1._x,this.mc.body.nose1._y,1);
      this.doSmoke(this.mc.body.nose2._x,this.mc.body.nose2._y,2);
      if(this.curState == FROZEN)
      {
         this.doState(JUMP);
      }
   }
   function moveJaw()
   {
      this.jaw._rotation += 6;
      this.mc.body.lid1.nextFrame();
      this.mc.body.lid2.nextFrame();
      if(this.jaw._rotation >= JAW_MAX)
      {
         this.jaw._rotation = JAW_MAX;
         clearInterval(this.jawID);
         this.hittable = true;
         this.shakeJaw();
      }
      this.lever._rotation = this.jaw._rotation * 3.2 + 40;
   }
   function getMad()
   {
      var ct;
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         t++;
         if(t % 5 == 0)
         {
            ct = this.transform.colorTransform;
            if(ct.redOffset == 0)
            {
               ct.redOffset = 100;
               ct.greenOffset = 0;
               ct.blueOffset = 0;
            }
            else
            {
               ct.redOffset = ct.greenOffset = 0;
            }
            this.transform.colorTransform = ct;
         }
         if(t > 50)
         {
            delete this.onEnterFrame;
            ct = this.transform.colorTransform;
            ct.redOffset = ct.greenOffset = 0;
            this.transform.colorTransform = ct;
            this.control.doState(this.control.curState);
         }
      };
      this.mc.body.lid1.gotoAndStop(1);
      this.mc.body.lid2.gotoAndStop(1);
   }
   function fadeInHeat()
   {
      var _loc2_ = this.mc.body.mouthHeat;
      _loc2_._alpha = 0;
      _loc2_._visible = false;
      _loc2_.t = 0;
      _loc2_.onEnterFrame = function()
      {
         if(this.t++ == 5)
         {
            this._visible = true;
            this._x = this.savex;
         }
         else if(this.t > 5)
         {
            this._alpha += 2;
         }
         if(this._alpha >= 100)
         {
            this._alpha = 100;
            delete this.onEnterFrame;
         }
      };
   }
   function fadeOutHeat()
   {
      var _loc2_ = this.mc.body.mouthHeat;
      _loc2_.onEnterFrame = function()
      {
         this._alpha -= 10;
         if(this._alpha <= 0)
         {
            this._visible = false;
            this._x -= 100;
            delete this.onEnterFrame;
         }
      };
   }
   function openMouth()
   {
      this.fadeInHeat();
      var recall = this;
      var crank = this.lever;
      this.jaw.onEnterFrame = function()
      {
         this._rotation++;
         if(this._rotation >= JAW_MAX)
         {
            delete this.onEnterFrame;
            recall.doFire();
            this._rotation = JAW_MAX;
         }
         crank._rotation = this._rotation * 3.2 + 40;
      };
   }
   function shakeJaw()
   {
      var crank = this.lever;
      var recall = this;
      var t = 0;
      this.jaw.onEnterFrame = function()
      {
         t += 1;
         if(t > 100)
         {
            delete this.onEnterFrame;
            recall.unpause();
         }
         else
         {
            this._rotation += 2 * Math.random() - 1;
            crank._rotation = this._rotation * 3.2 + 40;
         }
      };
   }
   function closeMouth(speed)
   {
      this.fadeOutHeat();
      var crank = this.lever;
      if(speed == null)
      {
         speed = 1;
      }
      this.mc.body.lid1.gotoAndStop(1);
      this.mc.body.lid2.gotoAndStop(1);
      this.jaw.onEnterFrame = function()
      {
         this._rotation -= speed;
         if(this._rotation <= JAW_MIN)
         {
            delete this.onEnterFrame;
            this._rotation = JAW_MIN;
         }
         crank._rotation = this._rotation * 3.2 + 40;
      };
      clearInterval(this.jawID);
      this.jawID = -1;
   }
   function doHorn()
   {
      this.client.fireHorn();
      var me = this;
      var _loc2_ = new Object();
      _loc2_.onDone = function()
      {
         clearInterval(this.id);
         me.doState(MOVE);
         false;
      };
      _loc2_.id = setInterval(_loc2_,"onDone",1000);
   }
   function growHorn()
   {
      var _loc2_ = this.mc.body.horn;
      var savex = _loc2_._x;
      var savey = _loc2_._y;
      _loc2_._y += _loc2_._height;
      _loc2_._visible = true;
      _loc2_.onEnterFrame = function()
      {
         this._y--;
         if(Math.abs(this._y - savey) < 1)
         {
            delete this.onEnterFrame;
            this._x = savex;
            this._y = savey;
         }
      };
   }
   function isHittable()
   {
      return this.hittable;
   }
   function isActive()
   {
      return this.active;
   }
   function doWait()
   {
      this.doReset();
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         t += 0.1;
         if(t > 3.1)
         {
            delete this.onEnterFrame;
            this.control.pickState();
         }
      };
   }
   function pickState()
   {
      var _loc2_ = this.client.getChar();
      if(_loc2_.currentSpecialHit != null && this.life < MAX_LIFE)
      {
         this.curState = JUMP;
      }
      else if(_loc2_.currentHit != null && this.life == 1)
      {
         this.curState = HORN;
      }
      else if(_loc2_._x < this.mc._x)
      {
         this.curState = TAIL;
      }
      else
      {
         this.curState = FIRE;
      }
      this.doState(this.curState);
   }
   function doMove()
   {
      var _loc2_ = Math.random() * 450 + 300;
      this.driveTo(_loc2_);
   }
   function doArrive()
   {
      if(this.curState != DIE)
      {
         this.nextState();
      }
      else
      {
         this.bigRumble();
      }
   }
   function driveTo(destX)
   {
      if(this.mc._x < destX)
      {
         this.mc.vx = 5;
      }
      else
      {
         this.mc.vx = -5;
      }
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         this._x += this.vx;
         this.gear1._rotation = this.gear2._rotation += this.vx;
         if(Math.abs(this._x - destX) < 10)
         {
            delete this.onEnterFrame;
            this.control.doArrive();
         }
         else if(Math.abs(this._x - destX) < 50)
         {
            this.vx *= DAMPEN;
         }
         t += 0.1;
         this.body._rotation = 10 * Math.sin(t);
      };
   }
   function doReset()
   {
      this.mc.vx = 0;
      this.mc.body.onEnterFrame = function()
      {
         if(Math.abs(this._rotation) < 3)
         {
            delete this.onEnterFrame;
            this._rotation = 0;
         }
         else
         {
            this._rotation -= this._rotation / 8;
         }
      };
   }
   function destruct()
   {
      this.client.doEndScene();
      this.driveTo(520);
   }
   function bigRumble()
   {
      this.doReset();
      this.client.finalShake();
      var t = 0;
      this.mc.onEnterFrame = function()
      {
         t += 0.1;
         this.body._y = 60 * Math.sin(1.5 * t);
         if(this.body._y < 0)
         {
            this.base._y = this.body._y / 2;
         }
         else
         {
            this.control.client.finalShake();
            this.base._y = 0;
         }
         this.lever._y = this.base._y;
         if(t >= 12.566370614359172)
         {
            delete this.onEnterFrame;
            this.control.doFall();
         }
      };
   }
   function doFall()
   {
      this.client.dropBridge();
      var vx = 0;
      var vy = 0;
      var omega = 0;
      var a = 0;
      var gravity = 1;
      this.mc.onEnterFrame = function()
      {
         var _loc2_ = 0.017453292519943295 * this._rotation;
         omega = gravity * Math.cos(_loc2_);
         this._rotation += omega + 1;
         a = gravity * Math.sin(_loc2_);
         vx = a * Math.cos(_loc2_) + 1;
         vy += a * Math.sin(_loc2_);
         this._x += vx;
         this._y += vy;
         if(this._y > 1300)
         {
            delete this.onEnterFrame;
            this.control.client.throwOrb();
         }
      };
   }
   function stopSmoke()
   {
      delete this.mc.body.smoke1.onEnterFrame;
      delete this.mc.body.smoke2.onEnterFrame;
   }
   function doSmoke(x, y, id)
   {
      var _loc3_ = this.mc.body.createEmptyMovieClip("smoke" + id,100 + id);
      _loc3_._x = x;
      _loc3_._y = y;
      _loc3_.i = 0;
      _loc3_.onEnterFrame = function()
      {
         var _loc2_ = this.attachMovie("Smoke","s" + this.i++,this.i);
         _loc2_._x = 2 * Math.random() - 1;
         _loc2_._y = 3 * Math.random();
         _loc2_.t = Math.random();
         this._alpha = 20;
         _loc2_.A = 2 * Math.random() + 1;
         _loc2_._xscale = _loc2_._yscale = 80 + 40 * Math.random();
         _loc2_.onEnterFrame = function()
         {
            this.t += 0.08;
            this._xscale += 2;
            this._yscale = this._xscale;
            this._x += this.t * this.A * Math.cos(this.t) * Math.sin(this.t);
            this._y -= 2;
            this._alpha--;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
      };
   }
}
