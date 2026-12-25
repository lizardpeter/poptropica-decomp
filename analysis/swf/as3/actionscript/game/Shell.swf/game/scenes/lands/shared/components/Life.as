package game.scenes.lands.shared.components
{
   import ash.core.Component;
   
   public class Life extends Component
   {
      
      public var regenRate:Number = 0;
      
      public var targetLife:Number;
      
      public var curLife:Number;
      
      public var maxLife:Number;
      
      public var _hittable:Boolean = true;
      
      public var alive:Boolean = true;
      
      public var hitResetTime:Number = 2;
      
      public var _resetTimer:Number;
      
      public var _resetting:Boolean;
      
      public var draining:Boolean;
      
      public function Life(lifeMax:Number, regen:Number = 0, lifeCur:Number = -1)
      {
         super();
         this.maxLife = lifeMax;
         if(lifeCur > 0 && lifeCur != lifeMax)
         {
            this.curLife = this.targetLife = lifeCur;
         }
         else
         {
            this.curLife = this.targetLife = lifeMax;
         }
         this.regenRate = regen;
      }
      
      public function setCurrentLife(newLife:Number) : void
      {
         this.curLife = this.targetLife = newLife;
      }
      
      public function drainHit(loseAmt:Number) : void
      {
         if(!this.hittable)
         {
            return;
         }
         this.targetLife -= loseAmt;
         this.draining = true;
      }
      
      public function forceHit(loseAmt:Number) : void
      {
         if(this.alive && this._hittable)
         {
            this.targetLife -= loseAmt;
         }
      }
      
      public function hit(loseAmt:Number = 1) : void
      {
         if(!this.hittable)
         {
            return;
         }
         this.targetLife -= loseAmt;
         if(this.hitResetTime > 0)
         {
            this._resetTimer = this.hitResetTime;
            this._resetting = true;
         }
      }
      
      public function heal(healAmt:Number) : void
      {
         this.targetLife += healAmt;
         if(this.maxLife > 0 && this.targetLife > this.maxLife)
         {
            this.targetLife = this.maxLife;
         }
      }
      
      public function respawn(startLife:int = -1) : void
      {
         if(startLife > 0)
         {
            this.curLife = this.targetLife = startLife;
         }
         this.alive = true;
         this.waitReset();
      }
      
      public function waitReset() : void
      {
         this._resetTimer = this.hitResetTime;
         this._resetting = true;
         this._hittable = false;
      }
      
      public function set hittable(b:Boolean) : void
      {
         this._hittable = b;
      }
      
      public function get hittable() : Boolean
      {
         return this.alive && this._hittable && !this._resetting;
      }
   }
}

