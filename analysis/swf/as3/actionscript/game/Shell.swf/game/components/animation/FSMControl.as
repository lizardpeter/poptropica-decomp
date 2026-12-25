package game.components.animation
{
   import ash.core.Component;
   import game.systems.animation.FSMState;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class FSMControl extends Component
   {
      
      private var _active:Boolean = true;
      
      public var _invalidate:Boolean = false;
      
      private var _states:Vector.<FSMState>;
      
      private var _currentState:FSMState;
      
      public var stateChange:Signal;
      
      public function FSMControl()
      {
         super();
         _states = new Vector.<FSMState>();
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(param1:Boolean) : void
      {
         if(param1 && !_active)
         {
            _invalidate = true;
         }
         _active = param1;
      }
      
      public function get state() : FSMState
      {
         return _currentState;
      }
      
      public function hasType(param1:String) : Boolean
      {
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _states.length)
         {
            if(_states[_loc2_].type == param1)
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function setState(param1:String = "") : void
      {
         if(_currentState)
         {
            if(_currentState.type == param1)
            {
               return;
            }
         }
         var _loc2_:FSMState = getState(param1);
         if(_loc2_)
         {
            if(_currentState != null)
            {
               _currentState.exit();
            }
            _currentState = _loc2_;
            _invalidate = true;
         }
      }
      
      public function addState(param1:FSMState, param2:String = "") : FSMState
      {
         if(DataUtils.validString(param2))
         {
            param1.type = param2;
         }
         var _loc3_:int = getStateIndex(param1.type);
         if(_loc3_ == -1)
         {
            _states.push(param1);
            return param1;
         }
         _states[_loc3_] = param1;
         return param1;
      }
      
      public function getState(param1:String) : FSMState
      {
         var _loc3_:FSMState = null;
         var _loc2_:uint = 0;
         if(_currentState)
         {
            if(_currentState.type == param1)
            {
               return _currentState;
            }
         }
         _loc2_ = 0;
         while(_loc2_ < _states.length)
         {
            _loc3_ = _states[_loc2_];
            if(_loc3_.type == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      private function getStateIndex(param1:String) : int
      {
         var _loc3_:FSMState = null;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _states.length)
         {
            _loc3_ = _states[_loc2_];
            if(_loc3_.type == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function removeState(param1:String) : void
      {
         var _loc3_:FSMState = null;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _states.length)
         {
            _loc3_ = _states[_loc2_];
            if(_loc3_.type == param1)
            {
               _loc3_.destroy();
               _states.splice(_loc2_,1);
               return;
            }
            _loc2_++;
         }
      }
      
      public function removeAll() : void
      {
         var _loc2_:FSMState = null;
         var _loc1_:uint = 0;
         _loc1_ = 0;
         while(_loc1_ < _states.length)
         {
            _loc2_ = _states[_loc1_];
            _loc2_.destroy();
            _loc1_++;
         }
         _states.length = 0;
      }
      
      public function check(param1:String) : Boolean
      {
         var _loc2_:FSMState = getState(param1);
         if(_loc2_)
         {
            return _loc2_.check();
         }
         return false;
      }
   }
}

