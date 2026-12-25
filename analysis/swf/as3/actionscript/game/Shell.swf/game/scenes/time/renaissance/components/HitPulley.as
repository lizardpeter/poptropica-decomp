package game.scenes.time.renaissance.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class HitPulley extends Component
   {
      
      public var pointOne:Point;
      
      public var pointTwo:Point;
      
      public var acceleration:Number = 100;
      
      public var hitSource:Boolean = false;
      
      public function HitPulley()
      {
         super();
      }
   }
}

