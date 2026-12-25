package game.components.entity.character.part
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class Part extends Component
   {
      
      public var id:String;
      
      public var type:String;
      
      public var jointId:String;
      
      public var springTo:String;
      
      public var loaded:Signal;
      
      public function Part()
      {
         super();
         loaded = new Signal(Part);
      }
   }
}

