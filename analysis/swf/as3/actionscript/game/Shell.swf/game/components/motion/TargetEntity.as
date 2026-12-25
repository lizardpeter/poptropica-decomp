package game.components.motion
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   
   public class TargetEntity extends Component
   {
      
      private const DEFAULT_MIN:int = 100;
      
      public var active:Boolean = true;
      
      public var forceTarget:Boolean = false;
      
      public var minTargetDelta:Point;
      
      public var target:Spatial;
      
      public var offset:Point;
      
      public var applyCameraOffset:Boolean = false;
      
      public function TargetEntity(param1:int = 100, param2:int = 100, param3:Spatial = null, param4:Boolean = false)
      {
         super();
         minTargetDelta = new Point(param1,param2);
         this.target = param3;
         this.applyCameraOffset = param4;
      }
   }
}

