package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.tools.ListIteratingSystem;
   import flash.display.MovieClip;
   import game.scenes.virusHunter.shared.components.RedBloodCell;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.RedBloodCellMotionNode;
   import game.util.EntityUtils;
   
   public class RedBloodCellSystem extends ListIteratingSystem
   {
      
      private var _creator:EnemyCreator;
      
      public function RedBloodCellSystem(creator:EnemyCreator)
      {
         super(RedBloodCellMotionNode,updateNode);
         _creator = creator;
      }
      
      private function updateNode(node:RedBloodCellMotionNode, time:Number) : void
      {
         if(EntityUtils.sleeping(node.entity))
         {
            node.redBloodCell.state = "inactive";
            node.entity.remove(RedBloodCell);
            _creator.releaseEntity(node.entity);
            return;
         }
         var cell:RedBloodCell = node.redBloodCell;
         var display:MovieClip = node.display.displayObject as MovieClip;
         display = display.cell;
         cell.angle += cell.turnSpeed;
         display.side1.x = cell.radius * Math.sin(cell.angle);
         display.side2.x = cell.radius * Math.sin(cell.angle + 3.141592653589793);
         display.side1.scaleX = Math.cos(cell.angle);
         display.side2.scaleX = Math.cos(cell.angle + 3.141592653589793);
         if(display.side1.scaleX < 0 && display.getChildIndex(display.side1) > display.getChildIndex(display.side2))
         {
            display.swapChildren(display.side1,display.side2);
         }
         else if(display.side1.scaleX > 0 && display.getChildIndex(display.side1) < display.getChildIndex(display.side2))
         {
            display.swapChildren(display.side1,display.side2);
         }
         if(node.damageTarget.damage > node.damageTarget.maxDamage)
         {
            node.redBloodCell.state = "die";
         }
         if(node.redBloodCell.state == "die")
         {
            if(node.spatial.scale <= 0)
            {
               node.redBloodCell.state = "inactive";
               node.entity.remove(RedBloodCell);
               _creator.releaseEntity(node.entity);
               _creator.createRandomPickup(node.spatial.x,node.spatial.y,false);
            }
            else
            {
               node.spatial.scale -= 0.1;
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(RedBloodCellMotionNode);
         super.removeFromEngine(systemManager);
      }
   }
}

