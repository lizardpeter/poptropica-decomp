class ActorNpc
{
   var curHit;
   var curState;
   var npc;
   var plat;
   var targetX;
   static var RUNNING = 1;
   static var JUMPING = 2;
   static var WALKING = 3;
   static var WINNING = 4;
   static var TARGETING = 5;
   var curSpeed = 0;
   var vy = 0;
   var gravity = 1.5;
   function ActorNpc(char, p)
   {
      this.npc = char;
      this.npc._xscale = - this.npc.charScale;
      this.targetX = this.npc._x;
      this.curHit = this.plat = p;
   }
   function update()
   {
      if(this.curHit == null)
      {
         this.vy += this.gravity;
         this.npc._y += this.vy;
         if(this.testPlat())
         {
            this.curHit = this.plat;
            this.vy = 0;
            this.run();
         }
      }
      var _loc2_ = this.targetX - this.npc._x;
      if(this.curState == TARGETING)
      {
         if(Math.abs(_loc2_) < 3)
         {
            this.npc._x = this.targetX;
            this.npc.avatar.gotoAndPlay("stand");
         }
         else
         {
            this.npc._x += Math.ceil(_loc2_ / 22);
         }
      }
      else if(Math.abs(_loc2_) <= 2)
      {
         this.npc._x = this.targetX;
      }
      else
      {
         this.npc._x += _loc2_ / 24;
      }
      if(this.curHit != null)
      {
         this.npc._y = this.curHit._y;
      }
   }
   function winUpdate()
   {
      if(this.curHit == null)
      {
         this.vy += this.gravity;
         this.npc._y += this.vy;
         if(!this.testPlat())
         {
         }
      }
   }
   function dieUpdate()
   {
      if(this.curHit == null)
      {
         this.vy += this.gravity;
         this.npc._y += this.vy;
         if(this.testPlat())
         {
            this.curHit = this.plat;
            this.vy = 0;
         }
      }
   }
   function walkTo(tx)
   {
      this.targetX = tx;
      this.curState = TARGETING;
   }
   function setTargetX(tx)
   {
      this.targetX = tx;
   }
   function testPlat()
   {
      if(this.vy < 0)
      {
         return false;
      }
      var _loc2_ = this.npc._y - this.plat._y;
      if(_loc2_ < -2)
      {
         return false;
      }
      this.npc._y = this.plat._y;
      return true;
   }
   function doTired()
   {
      this.npc.avatar.gotoAndPlay("sit");
   }
   function doMad()
   {
      this.npc.avatar.gotoAndPlay("grief");
   }
   function win()
   {
      this.curState = WINNING;
   }
   function fall()
   {
      this.npc.onEnterFrame = Delegate.create(this,this.doFall);
      this.npc.speed = 4;
      this.npc.vSpeed = -12;
      this.npc.avatar.gotoAndPlay("falling");
   }
   function doFall()
   {
      this.npc.vSpeed += 1.5;
      this.npc._x += this.npc.speed;
      this.npc._y += this.npc.vSpeed;
      _root.coordinate(this.npc);
   }
   function walk()
   {
      this.curState = WALKING;
      this.npc.avatar.gotoAndPlay("walk");
   }
   function run()
   {
      this.npc.avatar.gotoAndPlay("run");
   }
   function hop()
   {
      if(this.curHit == null)
      {
         return undefined;
      }
      this.curHit = null;
      this.vy = -16;
      this.npc.avatar.gotoAndPlay("jump1");
   }
   function jump()
   {
      if(this.curHit == null)
      {
         return undefined;
      }
      this.curHit = null;
      this.vy = -20;
      this.npc.avatar.gotoAndPlay("jump1");
   }
   function scare()
   {
      this.npc.avatar.head.mouth.gotoAndPlay("cry");
   }
   function getNpc()
   {
      return this.npc;
   }
}
