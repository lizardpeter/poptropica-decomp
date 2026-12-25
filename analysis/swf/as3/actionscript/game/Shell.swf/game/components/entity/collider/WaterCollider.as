package game.components.entity.collider
{
   import ash.core.Component;
   
   public class WaterCollider extends Component
   {
      
      public var isHit:Boolean;
      
      public var surface:Boolean = false;
      
      public var entered:Boolean = false;
      
      public var density:Number = 0.8;
      
      public var surfaceResistance:Number = 0.5;
      
      public var dampener:Number = 1;
      
      public var float:Boolean = true;
      
      public var percentSubmerged:Number = 0;
      
      public var viscosity:Number;
      
      public var densityHit:Number = 0.65;
      
      public var depth:Number = 0;
      
      public var ignoreSplash:Boolean = false;
      
      public var hitTimer:int = 0;
      
      public var surfaceOffset:Number = 0;
      
      public var floatAtSurface:Boolean = false;
      
      public function WaterCollider()
      {
         super();
      }
   }
}

