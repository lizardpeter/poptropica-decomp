package game.scenes.virusHunter.foreArm.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import engine.components.Spatial;
   import game.components.entity.Children;
   import game.components.entity.Parent;
   import game.components.timeline.Timeline;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.foreArm.components.BossSpawn;
   import game.scenes.virusHunter.foreArm.components.ForeArmState;
   import game.scenes.virusHunter.foreArm.nodes.BossSpawnNode;
   import game.scenes.virusHunter.foreArm.nodes.ForeArmStateNode;
   import game.scenes.virusHunter.shared.components.EvoVirus;
   import game.scenes.virusHunter.shared.nodes.GameStateNode;
   
   public class ForeArmBossSystem extends ListIteratingSystem
   {
      
      private const MAX_KIDS:int = 1;
      
      private var _events:VirusHunterEvents;
      
      private var _gameStateNodes:NodeList;
      
      private var _foreArmStateNodes:NodeList;
      
      private var _evoVirusNodes:NodeList;
      
      public function ForeArmBossSystem()
      {
         super(BossSpawnNode,updateNode);
      }
      
      private function updateNode(node:BossSpawnNode, time:Number) : void
      {
         var entity:Entity = null;
         var virus:EvoVirus = null;
         var length:int = 0;
         var number:int = 0;
         var foreArmStateNode:ForeArmStateNode = _foreArmStateNodes.head as ForeArmStateNode;
         var foreArmState:ForeArmState = foreArmStateNode.foreArmState;
         var bossSpawn:BossSpawn = node.bossSpawn;
         var spatial:Spatial = node.spatial;
         var timeline:Timeline = node.timeline;
         var kids:Children = node.children;
         if(foreArmState.state == "battle")
         {
            if(node.bossSpawn.bossState != "wounded" && node.bossSpawn.bossState != "dead" && node.bossSpawn.bossState != "hit")
            {
               if(kids.children.length < 1)
               {
                  if(bossSpawn.bossState != "spawn")
                  {
                     bossSpawn.bossState = "spawn";
                     timeline.gotoAndPlay("spawn");
                     group.shellApi.triggerEvent("spawn_evovirus");
                  }
               }
               length = int(kids.children.length);
               for(number = 0; number < length; )
               {
                  entity = kids.children.pop();
                  virus = entity.get(EvoVirus);
                  if(!virus)
                  {
                     entity.remove(Parent);
                  }
                  else
                  {
                     kids.children.push(entity);
                  }
                  number++;
               }
            }
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _gameStateNodes = systemManager.getNodeList(GameStateNode);
         _foreArmStateNodes = systemManager.getNodeList(ForeArmStateNode);
         _events = group.shellApi.islandEvents as VirusHunterEvents;
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(ForeArmStateNode);
      }
   }
}

