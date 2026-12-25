package game.scenes.con1.roofRace.NavigationSmart
{
   import flash.geom.Point;
   import game.systems.GameSystem;
   
   public class NavigationSmartSystem extends GameSystem
   {
      
      public function NavigationSmartSystem()
      {
         super(NavigationSmartNode,updateNode);
      }
      
      public function updateNode(node:NavigationSmartNode, time:Number) : void
      {
         var state:String = null;
         if(node.fsm.state)
         {
            state = node.fsm.state.type;
            if(state == "run" || state == "walk")
            {
            }
            if(state == "jump")
            {
               if(node.smart.state == "land")
               {
                  jump(node);
               }
            }
            if(node.target.targetReached)
            {
               reachedTarget(node);
            }
            node.smart.state = state;
         }
      }
      
      private function reachedTarget(node:NavigationSmartNode) : void
      {
         node.smart.tries = 0;
      }
      
      private function jump(node:NavigationSmartNode) : void
      {
         node.smart.tries++;
         if(node.smart.tries >= 3)
         {
            findACloserPathPoint(node);
         }
      }
      
      private function findACloserPathPoint(node:NavigationSmartNode) : void
      {
         var target:Point = null;
         var i:int = 0;
         var point:Point = null;
         var checkDistance:Number = NaN;
         node.smart.tries = 0;
         var distance:Number = 10000;
         var pos:Point = new Point(node.motion.x,node.motion.y);
         var pathNum:uint = 0;
         if(node.navigation.path == null)
         {
            return;
         }
         i = 0;
         while(i < node.navigation.path.length)
         {
            point = node.navigation.path[i];
            checkDistance = Point.distance(point,pos);
            if(checkDistance < distance)
            {
               distance = checkDistance;
               target = point;
               pathNum = uint(i);
            }
            i++;
         }
         node.navigation.index = pathNum;
         node.target.targetX = target.x;
         node.target.targetY = target.y;
      }
   }
}

