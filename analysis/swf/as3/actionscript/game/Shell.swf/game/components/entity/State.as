package game.components.entity
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.utils.Dictionary;
   import game.data.StateData;
   import org.osflash.signals.Signal;
   
   public class State extends Component
   {
      
      public var updateComplete:Signal;
      
      public var invalidate:Boolean = false;
      
      private var _hasChanged:Boolean = false;
      
      private var _states:Dictionary = new Dictionary();
      
      public function State()
      {
         super();
         _states = new Dictionary();
         updateComplete = new Signal(Entity);
      }
      
      public function set hasChanged(param1:Boolean) : void
      {
         _hasChanged = param1;
      }
      
      public function get hasChanged() : Boolean
      {
         return _hasChanged;
      }
      
      public function get states() : Dictionary
      {
         return _states;
      }
      
      public function addState(param1:String, param2:* = null) : StateData
      {
         var _loc3_:StateData = null;
         if(_states[param1] == null)
         {
            _loc3_ = new StateData(param1);
            _loc3_._parent = this;
            if(param2 != null)
            {
               _loc3_.value = param2;
            }
            _loc3_.invalidate = true;
            _states[param1] = _loc3_;
         }
         else
         {
            trace("Notification :: State :: addState :: state with id : " + param1 + " has already been added.");
            _loc3_ = _states[param1];
         }
         return _loc3_;
      }
      
      public function addStateData(param1:StateData) : StateData
      {
         if(_states[param1.id] == null)
         {
            _states[param1.id] = param1;
            param1._parent = this;
         }
         else
         {
            trace("Notification :: State :: addState :: state with id : " + param1.id + " has already been added.");
            param1 = _states[param1.id];
         }
         return param1;
      }
      
      public function setState(param1:String, param2:*) : void
      {
         var _loc3_:StateData = _states[param1];
         if(_loc3_)
         {
            StateData(_states[param1]).value = param2;
         }
      }
      
      public function getState(param1:String) : StateData
      {
         return _states[param1];
      }
      
      public function getLast() : StateData
      {
         var _loc3_:int = 0;
         var _loc2_:Dictionary = _states;
         for each(var _loc1_:StateData in _loc2_)
         {
            return _loc1_;
         }
         return null;
      }
   }
}

