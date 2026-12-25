package game.scenes.virusHunter.hand.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.scenes.virusHunter.hand.components.HandState;
   import game.scenes.virusHunter.hand.nodes.HandStateNode;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.creators.EnemyCreator;
   import game.scenes.virusHunter.shared.nodes.KillCountNode;
   import game.scenes.virusHunter.shared.nodes.WhiteBloodCellMotionNode;
   import org.osflash.signals.Signal;
   
   public class HandManagerSystem extends System
   {
      
      public var _removeSplinter:Signal;
      
      public var _loseWeapon:Signal;
      
      public var _lostWeapons:Signal;
      
      private var _startingDamage:Number;
      
      private var _creator:EnemyCreator;
      
      private var _handStateNodes:NodeList;
      
      private var _killCountNodes:NodeList;
      
      private var _whiteBloodCellNodes:NodeList;
      
      private var _scene:ShipScene;
      
      public function HandManagerSystem(scene:ShipScene, creator:EnemyCreator)
      {
         super();
         _scene = scene;
         _creator = creator;
         _removeSplinter = new Signal();
         _loseWeapon = new Signal(String);
         _lostWeapons = new Signal();
         _startingDamage = DamageTarget(_scene.shellApi.player.get(DamageTarget)).damage;
      }
      
      override public function update(time:Number) : void
      {
         var whiteBloodCellNode:WhiteBloodCellMotionNode = null;
         var handState:HandState = null;
         var target:Entity = null;
         var player:Entity = null;
         var entitySpawn:Entity = null;
         var killCountNode:KillCountNode = null;
         var damageTarget:DamageTarget = null;
         var sleep:Sleep = null;
         var spawn:EnemySpawn = null;
         var hazard:Hazard = null;
         var handStateNode:HandStateNode = _handStateNodes.head as HandStateNode;
         if(handStateNode)
         {
            player = _scene.shellApi.player;
            damageTarget = player.get(DamageTarget);
            switch((handState = handStateNode.handState).state)
            {
               case "battle":
                  killCountNode = _killCountNodes.head;
                  if(killCountNode.killCount.count["bacteria"] > 15)
                  {
                     entitySpawn = _scene.getEntityById("bacteria");
                     spawn = entitySpawn.get(EnemySpawn);
                     spawn.max = 0;
                     _removeSplinter.dispatch();
                     handState.state = "target_player";
                  }
                  break;
               case "target_player":
                  if(damageTarget.damage > _startingDamage)
                  {
                     if(damageTarget.damage >= damageTarget.maxDamage / 2 - 1)
                     {
                        whiteBloodCellNode = _whiteBloodCellNodes.head;
                        while(whiteBloodCellNode)
                        {
                           hazard = whiteBloodCellNode.entity.get(Hazard);
                           hazard.damage = 0.01;
                           whiteBloodCellNode = whiteBloodCellNode.next;
                        }
                        handState.state = "steal_shield";
                     }
                  }
                  break;
               case "steal_shield":
                  stealWeapon("shield",handState);
                  break;
               case "steal_shock":
                  stealWeapon("shock",handState);
                  break;
               case "steal_scalpel":
                  stealWeapon("scalpel",handState);
                  break;
               case "steal_goo":
                  stealWeapon("goo",handState);
                  break;
               case "steal_antiGrav":
                  stealWeapon("antiGrav",handState);
                  break;
               case "robbed":
                  whiteBloodCellNode = _whiteBloodCellNodes.head;
                  while(whiteBloodCellNode)
                  {
                     sleep = whiteBloodCellNode.sleep;
                     if(whiteBloodCellNode.spatial.x < 2000)
                     {
                        sleep.sleeping = true;
                        _lostWeapons.dispatch();
                     }
                     whiteBloodCellNode = whiteBloodCellNode.next;
                  }
                  break;
               case "escape":
                  whiteBloodCellNode = _whiteBloodCellNodes.head;
                  while(whiteBloodCellNode)
                  {
                     whiteBloodCellNode.whiteBloodCell.state = "aquire";
                     target = _scene.getEntityById("wBCTarget");
                     whiteBloodCellNode.target.target = target.get(Spatial);
                     whiteBloodCellNode = whiteBloodCellNode.next;
                  }
                  handState.state = "robbed";
            }
            if(damageTarget.damage >= damageTarget.maxDamage - 0.4)
            {
               damageTarget.damage -= 0.4;
            }
         }
      }
      
      private function stealWeapon(weaponType:String, handState:HandState) : void
      {
         var whiteBloodCellNode:WhiteBloodCellMotionNode = null;
         var target:Entity = null;
         whiteBloodCellNode = _whiteBloodCellNodes.head;
         while(whiteBloodCellNode)
         {
            if(!whiteBloodCellNode.whiteBloodCell.stealingWeapon)
            {
               whiteBloodCellNode.whiteBloodCell.state = "aquire";
               target = _scene.getEntityById("wBCTarget");
               whiteBloodCellNode.target.target = target.get(Spatial);
               whiteBloodCellNode.whiteBloodCell.stealingWeapon = true;
               handState.state = "idle";
               handState.spatial = whiteBloodCellNode.spatial;
               handState.motion = whiteBloodCellNode.motion;
               _loseWeapon.dispatch(weaponType);
               break;
            }
            whiteBloodCellNode = whiteBloodCellNode.next;
         }
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         _handStateNodes = systemManager.getNodeList(HandStateNode);
         _killCountNodes = systemManager.getNodeList(KillCountNode);
         _whiteBloodCellNodes = systemManager.getNodeList(WhiteBloodCellMotionNode);
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(HandStateNode);
         systemManager.releaseNodeList(WhiteBloodCellMotionNode);
         super.removeFromEngine(systemManager);
      }
   }
}

