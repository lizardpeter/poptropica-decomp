package game.scenes.gameJam.dancingZombie.systems
{
   import ash.core.Entity;
   import game.scenes.gameJam.dancingZombie.DanceGamePopup;
   import game.scenes.gameJam.dancingZombie.nodes.ZombieNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class ZombieSystem extends GameSystem
   {
      
      public static const DEAD:String = "dead";
      
      public static const REACHED:String = "reached";
      
      public function ZombieSystem()
      {
         super(ZombieNode,updateNode);
         super._defaultPriority = 3;
      }
      
      public function updateNode(node:ZombieNode, time:Number) : void
      {
         var nextTile:Entity = null;
         if(node.zombie.active)
         {
            if(node.zombie.health == 0)
            {
               node.zombie.health = -1;
               node.zombie.stateChanged.dispatch(node.entity,"dead");
               return;
            }
            if(node.zombie.health < 0)
            {
               return;
            }
            if(node.beat.beatHit)
            {
               if(node.zombie.beatMovements.indexOf(node.beat.measure) >= 0)
               {
                  node.display.visible = true;
                  node.zombie.coordinates = node.zombie.coordinates.add(node.zombie.direction);
                  if(node.zombie.coordinates.y < 6)
                  {
                     nextTile = (super.group as DanceGamePopup).getTileEntity(node.zombie.coordinates.y - 1,node.zombie.coordinates.x);
                     node.display.setContainer(EntityUtils.getDisplayObject(nextTile));
                  }
                  else
                  {
                     node.zombie.stateChanged.dispatch(node.entity,"reached");
                  }
               }
            }
         }
      }
   }
}

