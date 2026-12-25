package game.components.hit
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class Zone extends Component
   {
      
      public var inside:Signal = new Signal(String,String);
      
      public var entered:Signal = new Signal(String,String);
      
      public var exitted:Signal = new Signal(String,String);
      
      public var pointHit:Boolean = false;
      
      private var _shapeHit:Boolean = false;
      
      public function Zone()
      {
         super();
      }
      
      override public function destroy() : void
      {
         inside.removeAll();
         entered.removeAll();
         exitted.removeAll();
         super.destroy();
      }
      
      public function get shapeHit() : Boolean
      {
         return _shapeHit;
      }
      
      public function set shapeHit(param1:Boolean) : void
      {
         pointHit = !param1;
         _shapeHit = param1;
      }
   }
}

