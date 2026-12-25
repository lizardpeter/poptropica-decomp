class FPS_AI
{
   static var AMBLE = 1;
   static var ATTACK = 3;
   static var LEAVE = 4;
   static var ENTER = 5;
   static var WAIT = 7;
   static var PAUSE = 6;
   function FPS_AI(myNpc, startState)
   {
      mx.events.EventDispatcher.initialize(this);
      this.npc = myNpc;
      this.char = this.npc.getClip();
      if(startState != null)
      {
         this.curState = startState;
      }
      else
      {
         this.curState = FPS_AI.AMBLE;
      }
      this.pickTarget();
      this.timer = 0;
   }
   function doUpdate() /*: 5 */
   {
      this.timer++;
      var _loc2_ = this.npc.x - this.tx;
      if(this.curState == FPS_AI.ATTACK)
      {
         if(this.timer > 31 && this.npc.z < 30 && this.npc.x > 0 && this.npc.x < FPS_World.Bounds.xmax)
         {
            this.timer = 0;
            this.npc.dispatchEvent({type: "onNpcAttack", target: this.npc});
         }
         else if(Math.abs(_loc2_) < 20)
         {
            this.setState(FPS_AI.WAIT);
         }
      }
      else if(this.curState == FPS_AI.AMBLE)
      {
         if(Math.abs(_loc2_) < 20)
         {
            this.pickTarget();
         }
         else if(Math.random() < 0.04)
         {
            this.setState(FPS_AI.ATTACK);
         }
      }
      else if(this.curState == FPS_AI.WAIT)
      {
         if(Math.random() < 0.1)
         {
            this.setState(FPS_AI.ATTACK);
         }
      }
      else if(this.curState == FPS_AI.PAUSE)
      {
         return;
      }
      else if(Math.abs(_loc2_) < 20)
      {
         this.pickTarget();
      }
   }
   function pickTarget() /*: 5 */
   {
      var _loc2_ = FPS_World.Bounds;
      if(this.curState == FPS_AI.ATTACK)
      {
         this.tx = this.npc.x - 600 + 1200 * Math.random();
         if(this.tx < _loc2_.xmin)
         {
            this.tx = _loc2_.xmin + 10;
         }
         else if(this.tx > _loc2_.xmax)
         {
            this.tx = _loc2_.xmax - 10;
         }
         this.tz = this.npc.z - 80 - 80 * Math.random();
         if(this.tz > _loc2_.zmax)
         {
            this.tz = _loc2_.zmax;
         }
         else if(this.tz < 20)
         {
            this.tz = 20;
         }
      }
      else if(this.curState == FPS_AI.AMBLE)
      {
         this.tx = this.npc.x - 600 + 1200 * Math.random();
         if(this.tx < _loc2_.xmin)
         {
            this.tx = _loc2_.xmin + 10;
         }
         else if(this.tx > _loc2_.xmax)
         {
            this.tx = _loc2_.xmax - 10;
         }
         this.tz = this.npc.z - 80 + 80 * Math.random();
         if(this.tz > _loc2_.zmax)
         {
            this.tz = _loc2_.zmax;
         }
         else if(this.tz < 20)
         {
            this.tz = 20;
         }
      }
      else if(this.curState == FPS_AI.LEAVE)
      {
         if(this.char._x + this.char._width / 2 < _loc2_.xmin || this.char._x - this.char._width / 2 > _loc2_.xmax)
         {
            this.curState = FPS_AI.PAUSE;
            this.npc.dispatchEvent({type: "onNpcLeave", target: this.npc});
         }
         else
         {
            this.tz = this.npc.z;
            if(this.npc.x < _loc2_.xmax / 2)
            {
               this.tx = -this.char._width - 100;
            }
            else
            {
               this.tx = _loc2_.xmax + this.char._width + 200;
            }
         }
      }
      else if(this.curState == FPS_AI.ENTER)
      {
         if(this.npc.x > _loc2_.xmax / 4 && this.npc.x < _loc2_.xmax * 0.75)
         {
            this.setState(FPS_AI.AMBLE);
            return;
         }
         else
         {
            this.tx = _loc2_.xmax * (0.25 + 0.5 * Math.random());
            this.tz = 3 * _loc2_.zmax / 4;
         }
      }
      else if(this.curState == FPS_AI.WAIT)
      {
         this.tx = this.npc.x;
         this.tz = this.npc.z;
      }
      else if(this.curState == FPS_AI.PAUSE)
      {
         return;
      }
      this.npc.setTarget(this.tx, this.tz);
   }
   function onCollide(e, sepX)
   {
      if(sepX == true)
      {
         if(this.npc.x > e.x)
         {
            this.tx = this.npc.x + 100 + 200 * Math.random();
         }
         else
         {
            this.tx = this.npc.x - 100 - 200 * Math.random();
         }
         this.npc.setTarget(this.tx, this.tz);
      }
      else
      {
         if(Math.random() < 0.5)
         {
            this.tx = e.x + (this.char._width + e.getClip()._width) / 2 + 20 + 200 * Math.random();
         }
         else
         {
            this.tx = e.x - (this.char._width + e.getClip()._width) / 2 - 20 + 200 * Math.random();
         }
         if(this.npc.z > e.z)
         {
            this.tz = this.npc.z + 20 * Math.random();
         }
         else
         {
            this.tz = this.npc.z - 20 * Math.random();
         }
         this.npc.setTarget(this.tx, this.tz);
      }
   }
   function getState()
   {
      return this.curState;
   }
   function setState(s)
   {
      this.curState = s;
      this.pickTarget();
   }
   function getNpc()
   {
      return this.npc;
   }
}
