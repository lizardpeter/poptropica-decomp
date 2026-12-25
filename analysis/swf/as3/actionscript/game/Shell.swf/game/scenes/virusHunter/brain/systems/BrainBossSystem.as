package game.scenes.virusHunter.brain.systems
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import com.greensock.TimelineMax;
   import com.greensock.TweenLite;
   import com.greensock.TweenMax;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.scene.SceneInteraction;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.brain.Brain;
   import game.scenes.virusHunter.brain.components.IKReachBatch;
   import game.scenes.virusHunter.brain.components.NeuronReach;
   import game.scenes.virusHunter.brain.components.TentacleReach;
   import game.scenes.virusHunter.brain.neuron.Neuron;
   import game.scenes.virusHunter.brain.nodes.BrainBossNode;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.scenes.virusHunter.shared.nodes.VirusMotionNode;
   import game.util.SceneUtil;
   
   public class BrainBossSystem extends ListIteratingSystem
   {
      
      private static const ELECTRIC_ZAP:String = "electric_zap_06.mp3";
      
      private static const SPAWN_VIRUS:String = "flesh_impact_06.mp3";
      
      private static const LANDING:String = "small_pow_01.mp3";
      
      private static const WHITE_BLOOD_CELL_SWARM:String = "consume_virus_L.mp3";
      
      private var _attackRadius:Number = 360;
      
      private var _expanded:Boolean = false;
      
      private var _init:Boolean = false;
      
      private var _shocked:Boolean = false;
      
      private var _jumping:Boolean = false;
      
      private var _spawning:Boolean = false;
      
      private var _attacking:Boolean = false;
      
      private var _node:BrainBossNode;
      
      private var _sceneGroup:Brain;
      
      private var _container:DisplayObjectContainer;
      
      private var _timelineMax:TimelineMax;
      
      private var _timer:TimedEvent;
      
      private var _offScreenSpawn:EnemySpawn;
      
      private var _brain:Brain;
      
      private var _virusToSpawn:int = 0;
      
      private var _totalVirusToSpawn:int = 3;
      
      public function BrainBossSystem($container:DisplayObjectContainer, $group:Brain)
      {
         _sceneGroup = $group;
         _container = $container;
         super(BrainBossNode,updateNode);
      }
      
      private function updateNode($node:BrainBossNode, $time:Number) : void
      {
         var spawnSpatial:Spatial = null;
         var tRight:DisplayObject = null;
         var tLeft:DisplayObject = null;
         var sockets:DisplayObject = null;
         _node = super.nodeList.head;
         if(_node.brainBoss.active)
         {
            if($node.brainBoss.onNeuron.pulsing == true && $node.brainBoss.shocked == false)
            {
               shock();
            }
            spawnSpatial = Spatial(_node.brainBoss.spawnPoint.get(Spatial));
            spawnSpatial.x = _node.spatial.x;
            spawnSpatial.y = _node.spatial.y;
            if(_init == false)
            {
               init();
            }
            if(_expanded == true)
            {
               tRight = _node.display.displayObject["tenticleRight"];
               tLeft = _node.display.displayObject["tenticleLeft"];
               sockets = _node.display.displayObject["tenticleSockets"];
               tRight.x = sockets.x + 24;
               tRight.y = sockets.y;
               tLeft.x = sockets.x - 24;
               tLeft.y = sockets.y;
            }
            if(_expanded && !_shocked && !_jumping)
            {
               if(distanceToPlayer() <= _attackRadius && !_attacking)
               {
                  SceneUtil.addTimedEvent(_sceneGroup,new TimedEvent(1,1,attackPlayer));
               }
               else if(_attacking == true)
               {
                  if(distanceToPlayer() > _attackRadius)
                  {
                     _attacking = false;
                     SceneUtil.addTimedEvent(_sceneGroup,new TimedEvent(1,1,resetAttack));
                  }
               }
            }
         }
      }
      
      private function init() : void
      {
         _init = true;
         _node.timeline.handleLabel("idle",beginBattle,true);
         _node.timeline.handleLabel("spawnVirus",spawnVirus,false);
         _node.timeline.handleLabel("spawnVirus1",spawnVirus,true);
         _node.timeline.handleLabel("spawnVirus2",spawnVirus,true);
         _node.timeline.handleLabel("spawnVirus3",spawnVirus,true);
         _node.timeline.handleLabel("spawnVirus4",spawnVirus,true);
         _node.timeline.handleLabel("endDeath",removeEntity,true);
         var backRoomDoor:Entity = _sceneGroup.getEntityById("doorBloodStream");
         SceneInteraction(backRoomDoor.get(SceneInteraction)).reached.add(reachedDoor);
         _offScreenSpawn = ShipGroup(_sceneGroup.getGroupById("shipGroup")).createOffscreenSpawn("virus",12,0.5,40,140,5);
         _offScreenSpawn.max = 0;
      }
      
      private function beginBattle() : void
      {
         startIdle();
         SceneUtil.setCameraTarget(_sceneGroup as Scene,_sceneGroup.getEntityById("player"));
         _sceneGroup.playMessage("brain_bossInvuln",false);
      }
      
      private function reachedDoor($interactor:Entity, $interacted:Entity) : void
      {
      }
      
      private function startIdle() : void
      {
         _expanded = true;
      }
      
      private function attackPlayer() : void
      {
         _attacking = true;
         if(distanceToPlayer() <= _attackRadius && !_shocked && !_jumping)
         {
            TentacleReach(_node.brainBoss.leftTentacle.get(TentacleReach)).reverting = false;
            TentacleReach(_node.brainBoss.rightTentacle.get(TentacleReach)).reverting = false;
            TentacleReach(_node.brainBoss.leftTentacle.get(TentacleReach)).reaching = true;
            TentacleReach(_node.brainBoss.rightTentacle.get(TentacleReach)).reaching = true;
         }
      }
      
      private function resetAttack() : void
      {
         _attacking = false;
         if(distanceToPlayer() > _attackRadius)
         {
            TentacleReach(_node.brainBoss.leftTentacle.get(TentacleReach)).reaching = false;
            TentacleReach(_node.brainBoss.rightTentacle.get(TentacleReach)).reaching = false;
         }
      }
      
      private function spawnVirus() : void
      {
         var radians:Number = (_node.spatial.rotation + 90) * (3.141592653589793 / 180);
         var spawnPoint:Point = new Point(_node.spatial.x - 230 * Math.cos(radians),_node.spatial.y - 230 * Math.sin(radians));
         trace("SPAWN VIRUS");
         var shipGroup:ShipGroup = _sceneGroup.getGroupById("shipGroup") as ShipGroup;
         shipGroup.enemyCreator.create("virus",null,spawnPoint.x,spawnPoint.y,null,null,0,true,true);
         var audio:Audio = _node.entity.get(Audio);
         if(!audio)
         {
            audio = new Audio();
            _node.entity.add(audio);
         }
         audio.play("effects/" + "flesh_impact_06.mp3",false);
         if(_virusToSpawn > 0)
         {
            _virusToSpawn--;
            _node.timeline.handleLabel("spawnFinished",continueSpawning,true);
         }
         else
         {
            _timer = SceneUtil.addTimedEvent(_sceneGroup,new TimedEvent(15,1,playSpawnVirusAnimation));
         }
      }
      
      private function shock() : void
      {
         var node:VirusMotionNode = null;
         _timer.stop();
         _timer = null;
         _shocked = true;
         TentacleReach(_node.brainBoss.leftTentacle.get(TentacleReach)).reaching = false;
         TentacleReach(_node.brainBoss.rightTentacle.get(TentacleReach)).reaching = false;
         var audio:Audio = _node.entity.get(Audio);
         if(audio == null)
         {
            audio = new Audio();
            _node.entity.add(audio);
         }
         audio.play("effects/" + "electric_zap_06.mp3",false,"position");
         _timelineMax = new TimelineMax({
            "repeat":-1,
            "yoyo":true
         });
         _timelineMax.append(new TweenMax(_node.display.displayObject,0.2,{
            "glowFilter":{
               "color":13434675,
               "alpha":1,
               "blurX":15,
               "blurY":15,
               "quality":2
            },
            "colorMatrixFilter":{
               "contrast":1.7,
               "brightness":2
            }
         }));
         _timelineMax.append(new TweenMax(_node.display.displayObject,0.2,{
            "glowFilter":{
               "color":13434675,
               "alpha":0,
               "blurX":15,
               "blurY":15,
               "quality":2,
               "remove":true
            },
            "colorMatrixFilter":{}
         }));
         _node.timeline.gotoAndPlay("shock");
         _node.timeline.handleLabel("weak",endShock);
         _node.timeline.handleLabel("inAir",jump);
         _node.timeline.handleLabel("landFinished",delayedVirusSpawn);
         _node.brainBoss.shocked = true;
         SceneUtil.setCameraTarget(_sceneGroup as Scene,_node.entity);
         var nodeList:NodeList = super.systemManager.getNodeList(VirusMotionNode);
         node = nodeList.head;
         while(node)
         {
            node.damageTarget.damage = node.damageTarget.maxDamage;
            node = node.next;
         }
         if(_node.brainBoss.landingNeurons.length > _node.brainBoss.landIndex)
         {
            SceneUtil.addTimedEvent(_sceneGroup,new TimedEvent(5,1,recover));
         }
      }
      
      private function recover() : void
      {
         _node.timeline.gotoAndPlay("revive");
      }
      
      private function delayedVirusSpawn() : void
      {
         SceneUtil.addTimedEvent(_sceneGroup,new TimedEvent(1,1,playSpawnVirusAnimation));
      }
      
      private function continueSpawning() : void
      {
         _node.timeline.gotoAndPlay("spawn");
      }
      
      private function playSpawnVirusAnimation() : void
      {
         _node.timeline.gotoAndPlay("spawn");
         _virusToSpawn = _totalVirusToSpawn;
      }
      
      private function endShock() : void
      {
         var neuron:NeuronReach = null;
         SceneUtil.setCameraTarget(_sceneGroup as Scene,_sceneGroup.getEntityById("player"));
         _timelineMax.clear();
         TweenMax.to(_node.display.displayObject,0.2,{
            "glowFilter":{
               "color":13434675,
               "alpha":0,
               "blurX":15,
               "blurY":15,
               "quality":2,
               "remove":true
            },
            "colorMatrixFilter":{}
         });
         var neurons:IKReachBatch = _sceneGroup.getEntityById("neurons").get(IKReachBatch);
         for each(var ikReachEntity:Entity in neurons.ikReachBatch)
         {
            neuron = ikReachEntity.get(NeuronReach);
            neuron.reaching = false;
         }
         if(_node.brainBoss.landingNeurons.length <= _node.brainBoss.landIndex)
         {
            destroyBoss();
         }
      }
      
      private function jump() : void
      {
         var nextNeuron:Neuron = null;
         var neuronCRadius:Number = NaN;
         var nextRot:Number = NaN;
         var nextRadians:Number = NaN;
         var nextPoint:Point = null;
         _jumping = true;
         if(_node.brainBoss.landIndex > 2)
         {
            _offScreenSpawn.max += 1;
         }
         if(_node.brainBoss.landingNeurons.length > _node.brainBoss.landIndex)
         {
            nextNeuron = _node.brainBoss.landingNeurons[_node.brainBoss.landIndex];
            _node.brainBoss.landIndex++;
            _node.brainBoss.onNeuron = nextNeuron;
            neuronCRadius = 275;
            nextRot = nextNeuron.display.rotation;
            nextRadians = nextRot * (3.141592653589793 / 180);
            nextPoint = new Point(nextNeuron.display.x + neuronCRadius * Math.cos(nextRadians),nextNeuron.display.y + neuronCRadius * Math.sin(nextRadians));
            TweenLite.to(_node.spatial,2,{
               "x":nextPoint.x,
               "y":nextPoint.y,
               "rotation":nextRot,
               "onComplete":landBoss
            });
         }
      }
      
      private function landBoss() : void
      {
         _shocked = false;
         _jumping = false;
         _node.timeline.gotoAndPlay("land");
         _node.brainBoss.shocked = false;
         var audio:Audio = _node.entity.get(Audio);
         if(audio == null)
         {
            audio = new Audio();
            _node.entity.add(audio);
         }
         audio.play("effects/" + "small_pow_01.mp3",false,"position");
         startIdle();
      }
      
      private function localToLocal(fr:DisplayObject, to:DisplayObject) : Point
      {
         return to.globalToLocal(fr.localToGlobal(new Point()));
      }
      
      private function distanceToPlayer() : Number
      {
         var pD:DisplayObject = Display(_sceneGroup.getEntityById("player").get(Display)).displayObject;
         var bD:DisplayObject = _node.display.displayObject;
         return Math.sqrt((pD.x - bD.x) * (pD.x - bD.x) + (pD.y - bD.y) * (pD.y - bD.y));
      }
      
      private function destroyBoss() : void
      {
         _offScreenSpawn.max = 0;
         _expanded = false;
         _node.timeline.gotoAndPlay("death");
         var shipGroup:ShipGroup = _sceneGroup.getGroupById("shipGroup") as ShipGroup;
         shipGroup.createWhiteBloodCellSwarm(_node.spatial);
         var audio:Audio = _node.entity.get(Audio);
         if(!audio)
         {
            audio = new Audio();
            _node.entity.add(audio);
         }
         audio.play("effects/" + "consume_virus_L.mp3",false);
      }
      
      private function removeEntity() : void
      {
         _sceneGroup.spawnDevice(_node.spatial);
         _node.display.visible = false;
         var shipGroup:ShipGroup = _sceneGroup.getGroupById("shipGroup") as ShipGroup;
         shipGroup.whiteBloodCellExit();
      }
   }
}

