package game.scenes.deepDive3.shared.components
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class Drone extends Component
   {
      
      public var stateChange:Signal = new Signal(String);
      
      public var blockPlayer:Boolean = false;
      
      public var targetSpatial:Spatial;
      
      public var lookAtSpatial:Spatial;
      
      public var neanderSpatials:Vector.<Spatial> = new Vector.<Spatial>();
      
      public var bounds:Rectangle;
      
      public var scanPlayer:Signal = new Signal();
      
      public function Drone()
      {
         super();
      }
   }
}

