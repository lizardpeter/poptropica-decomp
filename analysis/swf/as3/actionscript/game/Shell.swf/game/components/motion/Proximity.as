package game.components.motion
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   import org.flintparticles.twoD.zones.Zone2D;
   import org.osflash.signals.Signal;
   
   public class Proximity extends Component
   {
      
      public var entered:Signal;
      
      public var exited:Signal;
      
      public var id:String;
      
      public var threshold:int;
      
      public var hotSpot:Spatial;
      
      public var isInside:Boolean = false;
      
      public var zone2D:Zone2D = null;
      
      private var _square:Boolean = true;
      
      private var _circle:Boolean = true;
      
      private var _zone:Boolean = true;
      
      public function Proximity(param1:int, param2:Spatial)
      {
         super();
         this.threshold = param1;
         if(param2)
         {
            this.hotSpot = param2;
         }
         else
         {
            trace("WARNING: If no hotspot is provided, this Proximity will be ineffective until its circle and square flags are cleared and a Zone2D is specified.");
         }
         entered = new Signal(Entity);
         exited = new Signal(Entity);
      }
      
      public function get squareTest() : Boolean
      {
         return _square;
      }
      
      public function set squareTest(param1:Boolean) : void
      {
         _square = false;
         if(param1)
         {
            _circle = _zone = false;
            _square = true;
         }
      }
      
      public function get circularTest() : Boolean
      {
         return _circle;
      }
      
      public function set circularTest(param1:Boolean) : void
      {
         _circle = false;
         if(param1)
         {
            _square = _zone = false;
            _circle = true;
         }
      }
      
      public function get zoneTest() : Boolean
      {
         return _zone;
      }
      
      public function set zoneTest(param1:Boolean) : void
      {
         _zone = false;
         if(param1)
         {
            _circle = _square = false;
            _zone = true;
         }
      }
   }
}

