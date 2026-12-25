package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class EnemySpawn extends Component
   {
      
      public var type:String;
      
      public var rate:Number = 1;
      
      public var max:int = 0;
      
      public var area:Rectangle;
      
      public var outsideArea:Boolean = true;
      
      public var distanceFromAreaEdge:Number = 0;
      
      public var offsetAreaByCameraPosition:Boolean = true;
      
      public var target:Spatial;
      
      public var createRange:Point;
      
      public var targetRange:Point;
      
      public var targetOffset:Number = 0;
      
      public var maxInitialVelocity:*;
      
      public var minInitialVelocity:*;
      
      public var _timeSinceLastSpawn:Number = 0;
      
      public var totalFromThisSpawn:int = 0;
      
      public var spawnCap:int = 0;
      
      public var useSpawnCap:Boolean = false;
      
      public var enemyDamage:Number;
      
      public var alwaysAquire:Boolean = false;
      
      public var ignoreOffScreenSleep:Boolean = false;
      
      public function EnemySpawn(type:String = null, rate:Number = 1, area:Rectangle = null, target:Spatial = null)
      {
         super();
         this.type = type;
         this.rate = rate;
         this.area = area;
         this.target = target;
      }
   }
}

