package game.scenes.cavern1.shared.components
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class MagneticData extends Component
   {
      
      private var _polarity:int = 1;
      
      private var _radius:Number = 0;
      
      public var polarityChanged:Signal = new Signal();
      
      public var radiusChanged:Signal = new Signal();
      
      public function MagneticData(polarity:int = 1, radius:Number = 200)
      {
         super();
         this.polarity = polarity;
         this.radius = radius;
      }
      
      public function get polarity() : int
      {
         return _polarity;
      }
      
      public function set polarity(value:int) : void
      {
         var previous:Number = NaN;
         if(_polarity != value)
         {
            previous = _polarity;
            _polarity = value;
            polarityChanged.dispatch(this,previous);
         }
      }
      
      public function get radius() : Number
      {
         return _radius;
      }
      
      public function set radius(value:Number) : void
      {
         var previous:Number = NaN;
         if(_radius != value)
         {
            previous = _radius;
            _radius = value;
            radiusChanged.dispatch(this,previous);
         }
      }
   }
}

