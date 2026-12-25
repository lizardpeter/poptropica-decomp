package game.scenes.virusHunter.day2Intestine.systems
{
   import ash.tools.ListIteratingSystem;
   import game.components.entity.Sleep;
   import game.scenes.virusHunter.day2Intestine.nodes.NerveMoveNode;
   import game.util.Utils;
   
   public class NerveMoveSystem extends ListIteratingSystem
   {
      
      public function NerveMoveSystem()
      {
         super(NerveMoveNode,updateNode);
      }
      
      private function updateNode(node:NerveMoveNode, time:Number) : void
      {
         if(node.entity.get(Sleep).sleeping)
         {
            return;
         }
         switch(node.nerveMove.state)
         {
            case "idle_state":
               updateState(node,time,"move_state",1,2);
               break;
            case "move_state":
               moveNerve(node,time,80);
               updateState(node,time,"idle_state",3,6);
               break;
            case "shock_state":
               moveNerve(node,time,140);
               updateState(node,time,"idle_state",3,6);
         }
      }
      
      private function updateState(node:NerveMoveNode, time:Number, nextState:String, min:Number, max:Number) : void
      {
         node.nerveMove.elapsedTime += time;
         if(node.nerveMove.elapsedTime >= node.nerveMove.waitTime)
         {
            node.nerveMove.elapsedTime = 0;
            node.nerveMove.waitTime = Utils.randNumInRange(min,max);
            node.nerveMove.state = nextState;
         }
      }
      
      private function moveNerve(node:NerveMoveNode, time:Number, speed:Number) : void
      {
         if(node.nerveMove.direction == true)
         {
            node.spatial.rotation += speed * time;
            if(node.spatial.rotation > 10)
            {
               node.spatial.rotation = 10;
               node.nerveMove.direction = false;
            }
         }
         else
         {
            node.spatial.rotation -= speed * time;
            if(node.spatial.rotation < -10)
            {
               node.spatial.rotation = -10;
               node.nerveMove.direction = true;
            }
         }
      }
   }
}

