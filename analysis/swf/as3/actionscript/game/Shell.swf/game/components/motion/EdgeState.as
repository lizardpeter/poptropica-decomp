package game.components.motion
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   import game.data.character.EdgeData;
   
   public class EdgeState extends Component
   {
      
      private var _states:Dictionary = new Dictionary();
      
      public function EdgeState()
      {
         super();
      }
      
      public function get(param1:String) : EdgeData
      {
         return this._states[param1];
      }
      
      public function add(param1:EdgeData) : EdgeData
      {
         if(!this._states[param1.id])
         {
            this._states[param1.id] = param1;
            return param1;
         }
         return null;
      }
      
      public function remove(param1:String) : EdgeData
      {
         var _loc2_:EdgeData = this._states[param1];
         if(_loc2_)
         {
            delete this._states[param1];
         }
         return _loc2_;
      }
   }
}

