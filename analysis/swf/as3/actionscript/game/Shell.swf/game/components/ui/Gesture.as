package game.components.ui
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.utils.Dictionary;
   import game.data.display.SpatialData;
   import game.data.ui.GestureState;
   
   public class Gesture extends Component
   {
      
      public var states:Dictionary;
      
      private var _state:GestureState;
      
      private var _animation:Entity;
      
      public var ripple:Entity;
      
      public function Gesture(param1:Entity, param2:Entity = null)
      {
         super();
         this.animation = param1;
         this.ripple = param2;
      }
      
      public function get up() : GestureState
      {
         return states["up"];
      }
      
      public function set up(param1:GestureState) : void
      {
         states["up"] = param1;
      }
      
      public function get down() : GestureState
      {
         return states["down"];
      }
      
      public function set down(param1:GestureState) : void
      {
         states["down"] = param1;
      }
      
      public function set state(param1:GestureState) : void
      {
         _state = param1;
         if(states[_state.state] == null)
         {
            states[_state.state] = _state;
         }
      }
      
      public function get state() : GestureState
      {
         return _state;
      }
      
      public function get animation() : Entity
      {
         return _animation;
      }
      
      public function set animation(param1:Entity) : void
      {
         _animation = param1;
         var _loc2_:Spatial = param1.get(Spatial);
         states = new Dictionary();
         up = new GestureState("up",new SpatialData(_loc2_));
         down = new GestureState("down",new SpatialData(_loc2_));
      }
      
      public function getState(param1:String) : GestureState
      {
         return states[param1];
      }
   }
}

