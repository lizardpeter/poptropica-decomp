package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class MoveTarget3D extends Component
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public var slowRadius:Number = 100;
      
      public var stopRadius:Number = 50;
      
      public var active:Boolean = false;
      
      public var useVelocityTarget:Boolean = false;
      
      public var acceleration:Number = 500;
      
      public var decceleration:Number = 2000;
      
      public var continuous:Boolean = false;
      
      public var velocityX:Number;
      
      public var velocityY:Number;
      
      public var velocityZ:Number;
      
      public var onReachedTarget:Signal;
      
      public function MoveTarget3D(tx:Number = 0, ty:Number = 0, tz:Number = 0)
      {
         super();
         this.x = tx;
         this.y = ty;
         this.z = tz;
         this.onReachedTarget = new Signal(Entity);
      }
      
      public function setVelocityTarget(tvx:Number, tvy:Number, tvz:Number) : void
      {
         this.velocityX = tvx;
         this.velocityY = tvy;
         this.velocityZ = tvz;
         this.useVelocityTarget = true;
         this.active = true;
      }
      
      public function setTarget(tx:Number, ty:Number, tz:Number = 0) : void
      {
         this.x = tx;
         this.y = ty;
         this.z = tz;
         this.useVelocityTarget = false;
         this.active = true;
      }
   }
}

