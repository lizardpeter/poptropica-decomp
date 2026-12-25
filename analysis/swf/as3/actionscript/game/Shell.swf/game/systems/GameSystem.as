package game.systems
{
   import ash.core.Node;
   import ash.tools.ListIteratingSystem;
   import game.util.EntityUtils;
   
   public class GameSystem extends ListIteratingSystem
   {
      
      public function GameSystem(param1:Class, param2:Function, param3:Function = null, param4:Function = null)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:Node = null;
         _loc2_ = super.nodeList.head;
         while(_loc2_)
         {
            if(!EntityUtils.sleeping(_loc2_.entity))
            {
               nodeUpdateFunction(_loc2_,param1);
            }
            _loc2_ = _loc2_.next;
         }
      }
   }
}

