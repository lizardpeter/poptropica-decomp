package game.scenes.mocktropica.poptropicaHQ.components
{
   import ash.core.Component;
   import org.as3commons.collections.ArrayList;
   
   public class Elevator extends Component
   {
      
      private var _floor:int;
      
      private var _isMoving:Boolean;
      
      private var _floors:ArrayList;
      
      public function Elevator(floor:int)
      {
         super();
         this._floor = floor;
         this._isMoving = false;
         this._floors = new ArrayList();
      }
      
      public function get floor() : int
      {
         return this._floor;
      }
      
      public function set floor(floor:int) : void
      {
         this._floor = floor;
      }
      
      public function get isMoving() : Boolean
      {
         return this._isMoving;
      }
      
      public function set isMoving(isMoving:Boolean) : void
      {
         this._isMoving = isMoving;
      }
      
      public function get floors() : ArrayList
      {
         return this._floors;
      }
   }
}

