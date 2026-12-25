package game.components.entity
{
   import ash.core.Component;
   import ash.core.Entity;
   import org.osflash.signals.Signal;
   
   public class NPCDetector extends Component
   {
      
      public var distance:Number;
      
      public var detected:Signal;
      
      public var yVariant:Number;
      
      public function NPCDetector(param1:Number, param2:Number = 0)
      {
         super();
         distance = param1;
         yVariant = param2;
         detected = new Signal(Entity);
      }
   }
}

