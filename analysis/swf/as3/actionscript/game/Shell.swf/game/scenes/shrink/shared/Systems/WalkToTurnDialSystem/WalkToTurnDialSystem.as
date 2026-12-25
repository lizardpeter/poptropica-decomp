package game.scenes.shrink.shared.Systems.WalkToTurnDialSystem
{
   import ash.core.Engine;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.character.PlayerNode;
   import game.systems.GameSystem;
   
   public class WalkToTurnDialSystem extends GameSystem
   {
      
      private var _playerNode:PlayerNode;
      
      public function WalkToTurnDialSystem()
      {
         super(WalkToTurnDialNode,updateNode);
         super._defaultPriority = 15;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _playerNode = systemManager.getNodeList(PlayerNode).head;
         super.addToEngine(systemManager);
      }
      
      public function updateNode(node:WalkToTurnDialNode, time:Number) : void
      {
         var velX:Number = NaN;
         var valueIncreasing:Boolean = false;
         if(_playerNode == null)
         {
            _playerNode = systemManager.getNodeList(PlayerNode).head;
         }
         if(node.walk.entityIdList.entities.length > 0)
         {
            velX = _playerNode.motion.velocity.x;
            _playerNode.spatial.x = node.walk.platformSpatial.x;
            if(velX == 0)
            {
               return;
            }
            valueIncreasing = false;
            if(velX > 0 && node.walk.valueScale > 0 || velX < 0 && node.walk.valueScale < 0)
            {
               valueIncreasing = true;
            }
            if(node.walk.value > node.walk.offValue && !node.walk.on)
            {
               node.walk.dialOn.dispatch();
               node.walk.on = true;
            }
            if(node.walk.value <= node.walk.offValue && node.walk.on)
            {
               node.walk.dialOff.dispatch();
               node.walk.on = false;
            }
            if(node.walk.value >= node.walk.maxValue && valueIncreasing)
            {
               if(!node.walk.loop)
               {
                  node.walk.value = node.walk.maxValue;
                  return;
               }
               node.walk.value = node.walk.minValue;
            }
            if(node.walk.value <= node.walk.minValue && !valueIncreasing)
            {
               if(!node.walk.loop)
               {
                  node.walk.value = node.walk.minValue;
                  return;
               }
               node.walk.value = node.walk.maxValue;
            }
            if(node.walk.rotate)
            {
               node.spatial.rotation -= velX * time / 5;
            }
            node.walk.value += velX * time * node.walk.valueScale / 5;
         }
      }
   }
}

