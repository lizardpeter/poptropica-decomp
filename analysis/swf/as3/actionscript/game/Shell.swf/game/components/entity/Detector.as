package game.components.entity
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class Detector extends Component
   {
      
      public var angle:Number;
      
      public var distance:Number;
      
      public var offset:Number;
      
      public var detectorHit:Signal;
      
      public function Detector(param1:Number, param2:Number, param3:Number = 90)
      {
         super();
         angle = param1;
         distance = param2;
         this.offset = param3;
         detectorHit = new Signal(Entity);
      }
   }
}

