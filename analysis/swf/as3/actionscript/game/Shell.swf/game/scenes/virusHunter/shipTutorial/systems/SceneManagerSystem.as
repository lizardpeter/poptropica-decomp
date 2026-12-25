package game.scenes.virusHunter.shipTutorial.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.components.GameState;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.GameStateNode;
   import game.scenes.virusHunter.shared.nodes.KillCountNode;
   import game.scenes.virusHunter.shipTutorial.ShipTutorial;
   import game.scenes.virusHunter.shipTutorial.components.SceneState;
   import game.scenes.virusHunter.shipTutorial.nodes.SceneStateNode;
   
   public class SceneManagerSystem extends System
   {
      
      private var _creator:EnemyCreator;
      
      private var _gameStateNodes:NodeList;
      
      private var _sceneStateNodes:NodeList;
      
      private var _killCountNodes:NodeList;
      
      private var _scene:ShipTutorial;
      
      public function SceneManagerSystem(scene:ShipTutorial, creator:EnemyCreator)
      {
         super();
         _scene = scene;
         _creator = creator;
      }
      
      override public function update(time:Number) : void
      {
         var gameState:GameState = null;
         var sceneState:SceneState = null;
         var killCountNode:KillCountNode = null;
         var virusSpawn:Entity = null;
         var spawn:EnemySpawn = null;
         var sceneStateNode:SceneStateNode = _sceneStateNodes.head as SceneStateNode;
         var gameStateNode:GameStateNode = _gameStateNodes.head as GameStateNode;
         if(sceneStateNode && gameStateNode)
         {
            gameState = gameStateNode.gameState;
            sceneState = sceneStateNode.sceneState;
            if(sceneState.state == "spawnVirus")
            {
               killCountNode = _killCountNodes.head;
               if(killCountNode.killCount.count["virus"] > 4)
               {
                  virusSpawn = _scene.getEntityById("virus");
                  spawn = virusSpawn.get(EnemySpawn);
                  spawn.max = 0;
                  sceneState.state = "eliminateVirus";
               }
            }
            else if(sceneState.state == "eliminateVirus")
            {
               if(_creator.getTotal("virus") == 0)
               {
                  sceneState.wait = 0.5;
                  sceneState.state = "finalDialog";
                  _scene.playMessage("end");
               }
            }
            else if(sceneState.state == "leaveTutorial")
            {
               if(sceneState.wait <= 0)
               {
                  sceneState.state = null;
                  _scene.shellApi.completeEvent("completed_tutorial");
                  _scene.shellApi.loadScene(sceneState.nextScene);
               }
               else
               {
                  sceneState.wait -= time;
               }
            }
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _gameStateNodes = systemManager.getNodeList(GameStateNode);
         _sceneStateNodes = systemManager.getNodeList(SceneStateNode);
         _killCountNodes = systemManager.getNodeList(KillCountNode);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(SceneStateNode);
         super.removeFromEngine(systemManager);
      }
   }
}

