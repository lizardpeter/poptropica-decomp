package game.components.ui
{
   import ash.core.Component;
   import flash.geom.Rectangle;
   import org.osflash.signals.Signal;
   
   public class GridSlot extends Component
   {
      
      public var onActivated:Signal = new Signal();
      
      public var onDeactivated:Signal = new Signal();
      
      public var invalidate:Boolean;
      
      private var _active:Boolean;
      
      public var reposition:Boolean;
      
      public var resize:Boolean;
      
      private var _deactivate:Boolean;
      
      private var _activate:Boolean;
      
      public var id:String;
      
      public var index:int;
      
      public var slotRect:Rectangle;
      
      public var offsetXPercent:Number = 0.5;
      
      public var offsetYPercent:Number = 0.5;
      
      public function GridSlot()
      {
         super();
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function get deactivate() : Boolean
      {
         return _deactivate;
      }
      
      public function set deactivate(param1:Boolean) : void
      {
         _deactivate = param1;
         if(_deactivate)
         {
            _activate = false;
            _active = false;
         }
      }
      
      public function get activate() : Boolean
      {
         return _activate;
      }
      
      public function set activate(param1:Boolean) : void
      {
         _activate = _active = param1;
         if(_activate)
         {
            _deactivate = false;
         }
      }
   }
}

