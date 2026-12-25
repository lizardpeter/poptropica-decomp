package game.components.hit
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.utils.Dictionary;
   import game.data.scene.DoorData;
   import org.osflash.signals.Signal;
   
   public class Door extends Component
   {
      
      public var data:DoorData;
      
      public var allData:Dictionary;
      
      public var open:Boolean;
      
      public var opened:Boolean;
      
      public var hitOpened:Boolean;
      
      public var opening:Signal = new Signal(Entity);
      
      public function Door()
      {
         super();
      }
      
      public function eventTriggered(param1:String, param2:Boolean = true, param3:Boolean = false, param4:String = null) : void
      {
         var _loc5_:DoorData = null;
         if(this.allData != null)
         {
            _loc5_ = this.allData[param1];
            if(_loc5_ != null)
            {
               data = _loc5_;
            }
         }
      }
   }
}

