package game.scenes.mocktropica.megaFightingBots.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Pathfinding;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.scenes.mocktropica.megaFightingBots.components.ArenaRobot;
   import game.scenes.mocktropica.megaFightingBots.nodes.ArenaNode;
   
   public class EnemyAISystem extends ListIteratingSystem
   {
      
      protected var _container:DisplayObjectContainer;
      
      protected var _sceneGroup:Group;
      
      public function EnemyAISystem($container:DisplayObjectContainer, $group:Group)
      {
         _sceneGroup = $group;
         _container = $container;
         super(ArenaNode,updateNode);
      }
      
      protected function updateNode($node:ArenaNode, $time:Number) : void
      {
         var robot:ArenaRobot = null;
         var display:MovieClip = null;
         var spatial:Spatial = null;
         var pathToPoint:Point = null;
         var validSquares:Vector.<Point> = undefined;
         var c:int = 0;
         var d:int = 0;
         var rand:int = 0;
         var pathfinder:Pathfinding = null;
         for each(var robotEntity:Entity in $node.arena.robots)
         {
            if(ArenaRobot(robotEntity.get(ArenaRobot)).playerRobot != true && !ArenaRobot(robotEntity.get(ArenaRobot)).freeze)
            {
               robot = robotEntity.get(ArenaRobot);
               display = Display(robotEntity.get(Display)).displayObject as MovieClip;
               spatial = robotEntity.get(Spatial);
               if(robot.atDestination == true)
               {
                  if(robot.aggression > Math.random())
                  {
                     pathToPoint = ArenaRobot($node.arena.playerRobot.get(ArenaRobot)).moveCoord;
                  }
                  else
                  {
                     validSquares = new Vector.<Point>();
                     for(c = 0; c < $node.arena.grid.length; )
                     {
                        for(d = 0; d < $node.arena.grid[c].length; )
                        {
                           if($node.arena.grid[c][d] != 0)
                           {
                              validSquares.push(new Point(d,c));
                           }
                           d++;
                        }
                        c++;
                     }
                     rand = Math.random() * validSquares.length;
                     pathToPoint = validSquares[rand];
                  }
                  pathfinder = new Pathfinding();
                  robot.path = pathfinder.findPathInternal($node.arena.grid,robot.moveCoord.y,robot.moveCoord.x,pathToPoint.y,pathToPoint.x);
                  robot.path.pop();
               }
               else if(robot.charging != true && playerInChargePath(robot,$node) && !robot.energyExhausted)
               {
                  robot.chargeDir = robot.currentFaceDir;
               }
            }
         }
      }
      
      private function playerInChargePath($robot:ArenaRobot, $node:ArenaNode) : Boolean
      {
         var square1:Point = null;
         var square2:Point = null;
         switch($robot.currentFaceDir)
         {
            case "right":
               square1 = new Point($robot.hitCoord.x + 1,$robot.hitCoord.y);
               square2 = new Point($robot.hitCoord.x + 2,$robot.hitCoord.y);
               break;
            case "left":
               square1 = new Point($robot.hitCoord.x - 1,$robot.hitCoord.y);
               square2 = new Point($robot.hitCoord.x - 2,$robot.hitCoord.y);
               break;
            case "down":
               square1 = new Point($robot.hitCoord.x,$robot.hitCoord.y + 1);
               square2 = new Point($robot.hitCoord.x,$robot.hitCoord.y + 2);
               break;
            case "up":
               square1 = new Point($robot.hitCoord.x,$robot.hitCoord.y - 1);
               square2 = new Point($robot.hitCoord.x,$robot.hitCoord.y - 2);
         }
         if(ArenaRobot($node.arena.playerRobot.get(ArenaRobot)).hitCoord.equals(square1) || Boolean(ArenaRobot($node.arena.playerRobot.get(ArenaRobot)).hitCoord.equals(square2)))
         {
            return true;
         }
         return false;
      }
   }
}

