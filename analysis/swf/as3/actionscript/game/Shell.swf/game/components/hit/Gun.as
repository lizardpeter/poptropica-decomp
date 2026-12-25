package game.components.hit
{
   import ash.core.Component;
   import game.data.scene.hit.HazardHitData;
   
   public class Gun extends Component
   {
      
      public var offsetX:Number = 0;
      
      public var offsetY:Number = 0;
      
      public var projectileLifespan:Number = 0;
      
      public var damage:Number = 0.25;
      
      public var type:String;
      
      public var projectileColor:uint;
      
      public var projectileSize:uint = 4;
      
      public var timeSinceLastShot:Number = 0;
      
      public var minimumShotInterval:Number = 0.5;
      
      public var velocity:Number = 0;
      
      public var activeX:Number = 0;
      
      public var activeY:Number = 0;
      
      public var gunBarrels:Number = 1;
      
      public var gunBarrelSeparation:Number = 0;
      
      public var gunBarrelAngleSeparation:Number = 0;
      
      public var level:uint = 0;
      
      public var maxLevel:uint = 4;
      
      public var projectileSpinRateMin:Number = 0;
      
      public var projectileSpinRateMax:Number = 0;
      
      public var hazardHitData:HazardHitData;
      
      public var state:String = "active";
      
      public const EXPAND:String = "expand";
      
      public const SELECTION:String = "selection";
      
      public const RETRACT:String = "retract";
      
      public const ACTIVE:String = "active";
      
      public const INACTIVE:String = "inactive";
      
      public function Gun()
      {
         super();
      }
   }
}

