package game.systems.animation
{
   import ash.core.Node;
   
   public class FSMState
   {
      
      public var type:String;
      
      protected var updateStage:Function;
      
      protected var _node:Node;
      
      public function FSMState()
      {
         super();
      }
      
      public function setNode(param1:Node) : void
      {
         _node = param1;
      }
      
      public function start() : void
      {
      }
      
      public function update(param1:Number) : void
      {
      }
      
      public function check() : Boolean
      {
         return false;
      }
      
      public function exit() : void
      {
      }
      
      public function destroy() : void
      {
         _node = null;
      }
   }
}

