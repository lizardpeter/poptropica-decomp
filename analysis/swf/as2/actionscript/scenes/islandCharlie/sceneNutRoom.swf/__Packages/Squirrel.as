class Squirrel extends MovieClip
{
   var curAnim;
   var curHit;
   var curState;
   var curTarget;
   var dispatchEvent;
   var falling;
   var nextState;
   var nut;
   var onEnterFrame;
   var targetX;
   var targetY;
   var timer;
   var vx;
   var vy;
   static var SHELLING = 1;
   static var CHASE = 2;
   static var RUN = 3;
   static var LEAP = 4;
   static var JUMP_ON = 5;
   static var JUMP_OFF = 6;
   static var PUSH = 7;
   static var PUSH_OFF = 8;
   static var STAND = 9;
   static var WAIT = 10;
   var moving = false;
   var runSpeed = 12;
   var jumpPower = -12;
   var leapPower = -4;
   var facing = 1;
   function Squirrel()
   {
      super();
      this.stop();
      this.timer = this.vx = this.vy = 0;
      mx.events.EventDispatcher.initialize(this);
   }
   function init()
   {
      this.waitRandom(80 * Math.random(),SHELLING);
   }
   function doStart()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.moving)
      {
         this._x += this.vx;
         this._y += this.vy;
         if(this.curHit == null)
         {
            this.vy += 1.5;
         }
      }
      if(this.curState == WAIT)
      {
         if(this.timer < 0)
         {
            return undefined;
         }
         if(--this.timer <= 0)
         {
            this.stateDone(this.nextState);
         }
      }
      else if(this.curState == CHASE)
      {
         this.runChar();
      }
      else if(this.curState == RUN)
      {
         this.runTarget();
      }
      else if(this.curState == JUMP_ON)
      {
         this.doJumpOn();
      }
      else if(this.curState == JUMP_OFF)
      {
         this.doJumpOff();
      }
      else if(this.curState == PUSH)
      {
         this.doPush();
      }
      else if(this.curState == LEAP)
      {
         if(this.curHit != null)
         {
            this.stateDone(STAND);
         }
      }
   }
   function runChar()
   {
      var _loc2_;
      if(this.curTarget._x > this._x)
      {
         _loc2_ = this.curTarget._x - this.curTarget._width / 2;
      }
      else
      {
         _loc2_ = this.curTarget._x + this.curTarget._width / 2;
      }
      var _loc4_ = _loc2_ - this._x;
      var _loc3_ = this.curTarget._y - this._y;
      if(_loc4_ < 0)
      {
         this._xscale = -65;
         this.vx += (- this.runSpeed - this.vx) / 8;
      }
      else
      {
         this._xscale = 65;
         this.vx += (this.runSpeed - this.vx) / 8;
      }
      if(_loc3_ > 10)
      {
         this.falling = true;
      }
      else
      {
         this.falling = false;
      }
      if(this.curState == CHASE && Math.abs(_loc3_) < 20 && Math.abs(_loc4_) < 80)
      {
         this.stateDone(STAND);
      }
   }
   function runTarget()
   {
      var _loc3_ = this.targetX - this._x;
      var _loc2_ = this.targetY - this._y;
      if(_loc3_ < 0)
      {
         this._xscale = -65;
         this.vx += (- this.runSpeed - this.vx) / 8;
      }
      else
      {
         this._xscale = 65;
         this.vx += (this.runSpeed - this.vx) / 8;
      }
      if(_loc2_ > 10)
      {
         this.falling = true;
      }
      else
      {
         this.falling = false;
      }
      if(this.curState == RUN && Math.abs(_loc2_) < 10 && Math.abs(_loc3_) < 80)
      {
         this.stateDone(STAND);
      }
   }
   function runLoc(tx, ty)
   {
      var _loc2_ = tx - this._x;
      var _loc3_ = ty - this._y;
      if(_loc2_ < -10)
      {
         this._xscale = -65;
         this.vx += (- this.runSpeed - this.vx) / 8;
      }
      else if(_loc2_ > 10)
      {
         this._xscale = 65;
         this.vx += (this.runSpeed - this.vx) / 8;
      }
      if(_loc3_ > 10)
      {
         this.falling = true;
      }
      else
      {
         this.falling = false;
      }
   }
   function doJumpOn()
   {
      var _loc2_ = this.curTarget._x - this._x;
      if(this.curTarget._y - this._y > 4)
      {
         this.runLoc(this._x,this.curTarget._y);
      }
      else
      {
         this.falling = false;
      }
      if(Math.abs(_loc2_) < 4)
      {
         this.vx = 0;
      }
      else if(Math.abs(_loc2_) < 12)
      {
         this.vx = _loc2_ / 10;
      }
   }
   function doJumpOff()
   {
      if(this.timer < 5)
      {
         this.timer = this.timer + 1;
         return undefined;
      }
      if(Math.abs(this.vx) > 12)
      {
         return undefined;
      }
      if(this._xscale > 0)
      {
         this.vx -= 4;
      }
      else
      {
         this.vx += 4;
      }
   }
   function doPush()
   {
      var _loc2_ = this.targetX - this.curTarget._x;
      var _loc3_ = this.targetY - this.curTarget._y;
      if(Math.abs(_loc3_) < 20 && Math.abs(_loc2_) < this.curTarget._width / 2)
      {
         this.stateDone(PUSH_OFF);
         return undefined;
      }
      if(this.targetX > this.curTarget._x)
      {
         _loc2_ = this.curTarget._x - 0.8 * this.curTarget._width - this._x;
      }
      else
      {
         _loc2_ = this.curTarget._x + 0.8 * this.curTarget._width - this._x;
      }
      if(Math.abs(_loc2_) > this.curTarget._width || this.curTarget._y - this._y > 10)
      {
         if(this.curAnim != RUN)
         {
            this.gotoAndPlay("running");
            this.curAnim = RUN;
         }
         this.runLoc(_loc2_ + this._x,this.curTarget._y);
         return undefined;
      }
      if(this.curAnim != PUSH)
      {
         this.falling = false;
         this.gotoAndPlay("pushing");
         this.curAnim = PUSH;
         this.vx = 0;
      }
      if(this.targetX < this._x)
      {
         this.curTarget._x = this._x - this.curTarget._width / 2;
         this._xscale = -65;
         this.vx += (-0.6 * this.runSpeed - this.vx) / 8;
      }
      else
      {
         this.curTarget._x = this._x + this.curTarget._width / 2;
         this._xscale = 65;
         this.vx += (0.6 * this.runSpeed - this.vx) / 8;
      }
      this.curTarget.targetX = this.curTarget._x;
      this.curTarget.speed = this.vx;
   }
   function animationDone()
   {
      if(this.curState == SHELLING)
      {
         this.stop();
         this.waitRandom(31 + 60 * Math.random(),SHELLING);
      }
      else if(this.curState == CHASE || this.curState == RUN)
      {
         this.gotoAndPlay("running");
      }
      else if(this.curState == LEAP)
      {
         this.stop();
      }
      else if(this.curState == JUMP_ON)
      {
         this.stateDone(JUMP_OFF);
      }
      else if(this.curState == JUMP_OFF)
      {
         this.stateDone();
      }
      else if(this.curState == PUSH)
      {
         this.gotoAndPlay("pushloop");
      }
      else if(this.curState == PUSH_OFF)
      {
         this.gotoAndStop(STAND);
      }
      else
      {
         this.stop();
      }
   }
   function testHit(plat)
   {
      if(this.vy < 0 || this.falling == true)
      {
         return false;
      }
      var _loc4_ = this._x - plat._x;
      if(Math.abs(_loc4_) > plat._width / 2)
      {
         return false;
      }
      var _loc3_ = this._y - plat._y;
      if(Math.abs(_loc3_) > 16)
      {
         return false;
      }
      this._y = plat._y;
      this.vy = 0;
      return true;
   }
   function throwNut()
   {
      this.dispatchEvent({target:this,type:"onThrowNut",nut:this.nut,scale:this.facing});
   }
   function stateDone(tempState)
   {
      var _loc2_ = this.curState;
      if(tempState != null)
      {
         this.setState(tempState);
      }
      else
      {
         this.stop();
      }
      this.dispatchEvent({target:this,type:"onStateDone",state:_loc2_});
   }
   function runTo(tx, ty)
   {
      this.moving = true;
      this.targetX = tx;
      this.targetY = ty;
      this.curState = RUN;
      this.gotoAndPlay("running");
   }
   function jumpTarget(target)
   {
      this.moving = true;
      if(target != null)
      {
         this.curTarget = target;
      }
      this.curState = JUMP_ON;
      this.gotoAndPlay("jumpon");
      this.vx = (target._x - this._x) / 31;
   }
   function pushTarget(target, tx, ty)
   {
      this.targetX = tx;
      this.targetY = ty;
      this.moving = true;
      this.curTarget = target;
      this.curState = PUSH;
   }
   function chaseTarget(target)
   {
      this.moving = true;
      this.curTarget = target;
      this.curState = CHASE;
      this.gotoAndPlay("running");
   }
   function setState(s)
   {
      this.curState = s;
      if(s == SHELLING)
      {
         this.gotoAndPlay("shelling");
      }
      else if(s == LEAP)
      {
         this.gotoAndPlay("leaping");
         this.vy = this.leapPower;
         this.vx = this.facing * 4;
         this.moving = true;
      }
      else if(s == STAND)
      {
         this.moving = false;
         this.vx = this.vy = 0;
         this.curAnim = STAND;
         this.gotoAndStop("standing");
      }
      else if(s == RUN)
      {
         this.moving = true;
         this.targetX = arguments[1];
         this.targetY = arguments[2];
         this.gotoAndPlay("running");
      }
      else if(s == CHASE)
      {
         this.moving = true;
         this.curTarget = arguments[1];
         this.gotoAndPlay("running");
      }
      else if(s == PUSH_OFF)
      {
         this.moving = false;
         this.vx = this.vy = 0;
         this.gotoAndPlay("pushoff");
      }
      else if(s == JUMP_OFF)
      {
         this.timer = 0;
         this.gotoAndPlay("jumpoff");
      }
      else if(s == WAIT)
      {
         this.timer = arguments[1];
         this.nextState = STAND;
      }
   }
   function faceTarget(char)
   {
      if(char._x > this._x)
      {
         this.facing = 1;
         this._xscale = 65;
      }
      else
      {
         this.facing = -1;
         this._xscale = -65;
      }
   }
   function setFacing(f)
   {
      this.facing = f;
      this._xscale = 65 * f;
   }
   function waitRandom(time, s)
   {
      this.nextState = s;
      this.timer = time;
      this.curState = WAIT;
   }
}
