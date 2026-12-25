package game.utils
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.nodes.CameraLayerNode;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.LooperCollider;
   import game.components.entity.MotionMaster;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.character.CharacterMovement;
   import game.components.entity.collider.ClimbCollider;
   import game.components.entity.collider.HazardCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.motion.Looper;
   import game.components.motion.MotionControlBase;
   import game.components.motion.Threshold;
   import game.creators.animation.FSMStateCreator;
   import game.creators.scene.MotionLayerCreator;
   import game.data.scene.CameraLayerData;
   import game.data.scene.hit.LooperHitData;
   import game.nodes.entity.character.FlyingPlatformStateNode;
   import game.nodes.hit.LooperHitNode;
   import game.nodes.motion.MotionWrapNode;
   import game.scene.template.AudioGroup;
   import game.scene.template.CameraGroup;
   import game.scenes.arab3.skyChase.SkyChase;
   import game.scenes.custom.questGame.QuestGame;
   import game.scenes.shrink.carGame.creators.RaceSegmentCreator;
   import game.systems.entity.LooperCollisionSystem;
   import game.systems.entity.LoopingObjectSystem;
   import game.systems.entity.MotionMasterSystem;
   import game.systems.entity.MotionWrapSystem;
   import game.systems.entity.character.states.FlyingPlatformHurt;
   import game.systems.entity.character.states.FlyingPlatformRide;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.util.MotionUtils;
   import org.osflash.signals.Signal;
   
   public class LoopingSceneUtils
   {
      
      private static const SEGMENTS:String = "segments";
      
      private static var _componentClasses:Array = [WallCollider,PlatformCollider,ClimbCollider,HazardCollider,WaterCollider,CharacterMovement,CharacterMotionControl,Motion];
      
      public function LoopingSceneUtils()
      {
         super();
      }
      
      public static function createMotion(scene:Scene, cameraStationary:Boolean, finishedRace:Function = null) : void
      {
         var cameraLayerNode:CameraLayerNode = null;
         var display:Display = null;
         var hitData:* = null;
         var id:Id = null;
         var interactiveLayerData:CameraLayerData = null;
         var layerData:CameraLayerData = null;
         var looper:Looper = null;
         var looperHitData:LooperHitData = null;
         var looperHitNode:LooperHitNode = null;
         var motionWrapNode:MotionWrapNode = null;
         var number:int = 0;
         var sleep:Sleep = null;
         var spatial:Spatial = null;
         var cameraTarget:Entity = null;
         var player:Entity = scene.shellApi.player;
         var cameraGroup:CameraGroup = CameraGroup(scene.getGroupById("cameraGroup"));
         var cameraLayerNodes:NodeList = scene.systemManager.getNodeList(CameraLayerNode);
         var isFirst:Boolean = true;
         var looperHitNodes:NodeList = scene.systemManager.getNodeList(LooperHitNode);
         var motionLayerCreator:MotionLayerCreator = new MotionLayerCreator();
         var motionMaster:MotionMaster = player.get(MotionMaster);
         var motionWrapSystem:MotionWrapSystem = new MotionWrapSystem();
         var motionWrapNodes:NodeList = scene.systemManager.getNodeList(MotionWrapNode);
         var motionXML:XML = scene.getData("motionMaster.xml");
         var orderedLayers:Array = cameraGroup.getOrderedLayers(scene.sceneData.layers);
         var segmentTiles:Boolean = false;
         if(cameraStationary)
         {
            spatial = player.get(Spatial);
            cameraTarget = new Entity();
            cameraTarget.add(new Spatial(0,spatial.y));
            scene.addEntity(cameraTarget);
            cameraGroup.setTarget(cameraTarget.get(Spatial),true);
         }
         else
         {
            cameraGroup.setTarget(player.get(Spatial),true);
         }
         if(!motionMaster && motionXML)
         {
            motionMaster = motionLayerCreator.createMotionMaster(scene,motionXML);
            player.add(motionMaster);
         }
         if(motionMaster)
         {
            cameraLayerNode = cameraLayerNodes.head;
            while(cameraLayerNode)
            {
               for(number = 0; number < orderedLayers.length; )
               {
                  layerData = orderedLayers[number];
                  id = cameraLayerNode.entity.get(Id);
                  if(layerData.id == id.id)
                  {
                     if(layerData.motionRate != 0)
                     {
                        motionLayerCreator.addLayerMotion(scene,motionMaster,cameraLayerNode.entity,layerData,isFirst);
                        isFirst = false;
                     }
                     if(layerData.id == "interactive")
                     {
                        interactiveLayerData = layerData;
                     }
                  }
                  number++;
               }
               cameraLayerNode = cameraLayerNode.next;
            }
            if(scene.getData("segmentPatterns.xml"))
            {
               interactiveLayerData.motionRate = 1;
               interactiveLayerData.subGroup = "segments";
               isFirst = true;
               motionWrapNode = motionWrapNodes.head;
               while(motionWrapNode)
               {
                  if(motionWrapNode.motionWrap.subGroup == "segments")
                  {
                     motionLayerCreator.addLayerMotion(scene,motionMaster,motionWrapNode.entity,interactiveLayerData,isFirst);
                     segmentTiles = true;
                     isFirst = false;
                  }
                  motionWrapNode = motionWrapNode.next;
               }
            }
            isFirst = true;
            looperHitNode = looperHitNodes.head;
            while(looperHitNode)
            {
               sleep = looperHitNode.sleep;
               if(looperHitNode.hitData)
               {
                  looperHitData = looperHitNode.hitData.components["looper"];
                  looper = looperHitNode.looperHit;
                  looper.type = looperHitNode.id.id.substr(0,looperHitNode.id.id.length - 1);
                  motionLayerCreator.addLoopingHitMotion(scene,motionMaster,looperHitNode.entity,looperHitData);
                  if(isFirst && looperHitData.active)
                  {
                     sleep = looperHitNode.entity.get(Sleep);
                     sleep.sleeping = false;
                     isFirst = false;
                  }
               }
               else
               {
                  looperHitData = new LooperHitData();
                  motionLayerCreator.addLoopingHitMotion(scene,motionMaster,looperHitNode.entity,looperHitData);
                  if(sleep.sleeping)
                  {
                     spatial = looperHitNode.spatial;
                     display = looperHitNode.display;
                     display.alpha = 0;
                  }
               }
               looperHitNode = looperHitNode.next;
            }
            scene.addSystem(motionWrapSystem);
            scene.addSystem(new DestinationSystem());
            scene.addSystem(new MotionMasterSystem());
            if(segmentTiles)
            {
               if(Boolean(finishedRace))
               {
                  if(!motionWrapSystem.finalTile)
                  {
                     motionWrapSystem.finalTile = new Signal();
                  }
                  motionWrapSystem.finalTile.addOnce(finishedRace);
               }
            }
         }
      }
      
      public static function setupPlayer(scene:Scene, fileName:String = "motionMaster.xml", progressClipX:MovieClip = null, progressClipY:MovieClip = null) : void
      {
         var motionMaster:MotionMaster = null;
         var player:Entity = scene.shellApi.player;
         player.add(new LooperCollider());
         var motionXML:XML = scene.getData(fileName);
         var motionLayerCreator:MotionLayerCreator = new MotionLayerCreator();
         if(motionXML)
         {
            motionMaster = motionLayerCreator.createMotionMaster(scene,motionXML,progressClipX,progressClipY);
            player.add(motionMaster);
         }
         var displayObject:MovieClip = player.get(Display).displayObject as MovieClip;
         var sprite:Sprite = new Sprite();
         sprite.graphics.beginFill(65280);
         sprite.graphics.drawRect(-10,-120,60,180);
         sprite.name = "hit";
         sprite.alpha = 0;
         displayObject.addChildAt(sprite,displayObject.numChildren);
         var audioGroup:AudioGroup = scene.getGroupById("audioGroup") as AudioGroup;
         if(audioGroup)
         {
            audioGroup.addAudioToEntity(player);
         }
      }
      
      public static function setupFlyingPlayer(scene:Scene, rotation:Number = 0) : void
      {
         var player:Entity = scene.shellApi.player;
         var fsmControl:FSMControl = player.get(FSMControl);
         fsmControl.removeAll();
         var stateCreator:FSMStateCreator = new FSMStateCreator();
         var stateClasses:Vector.<Class> = new <Class>[FlyingPlatformHurt,FlyingPlatformRide];
         stateCreator.createStateSet(stateClasses,player,FlyingPlatformStateNode);
         fsmControl.setState("ride");
         scene.addSystem(new MoveToTargetSystem(scene.shellApi.viewportWidth,scene.shellApi.viewportHeight),7);
         scene.addSystem(new MotionControlBaseSystem(),10);
         MotionUtils.zeroMotion(player);
         if(player.has(CharacterMotionControl))
         {
            CharacterMotionControl(player.get(CharacterMotionControl)).spinEnd = true;
         }
         Motion(player.get(Motion)).rotation = 0;
         Spatial(player.get(Spatial)).rotation = rotation;
      }
      
      public static function startFlyingPlayer(scene:Scene, componentInstances:Array) : void
      {
         var index:int = 0;
         var player:Entity = scene.shellApi.player;
         for(index = _componentClasses.length - 1; index > -1; )
         {
            componentInstances.push(player.remove(_componentClasses[index]));
            index--;
         }
         var motion:Motion = new Motion();
         motion.maxVelocity = new Point(800,500);
         player.add(motion);
      }
      
      public static function endFlyingPlayer(scene:Scene, componentInstances:Array) : void
      {
         var index:int = 0;
         var player:Entity = scene.shellApi.player;
         player.remove(MotionControlBase);
         for(index = componentInstances.length - 1; index > -1; )
         {
            player.add(componentInstances[index]);
            index--;
         }
         componentInstances = [];
         MotionUtils.zeroMotion(player);
      }
      
      public static function triggerLayers(scene:Scene) : void
      {
         var motionWrapNode:MotionWrapNode = null;
         var motionMaster:MotionMaster = scene.shellApi.player.get(MotionMaster);
         motionMaster.active = true;
         var motionWrapNodes:NodeList = scene.systemManager.getNodeList(MotionWrapNode);
         motionWrapNode = motionWrapNodes.head;
         while(motionWrapNode)
         {
            trace("Starting motion on wrap layer : " + Id(motionWrapNode.entity.get(Id)).id);
            motionWrapNode.motionWrap.startMotion(motionWrapNode);
            motionWrapNode = motionWrapNode.next;
         }
      }
      
      public static function triggerObstacles(scene:Scene) : void
      {
         scene.addSystem(new LoopingObjectSystem());
         scene.addSystem(new LooperCollisionSystem());
      }
      
      public static function toggleLooperEvent(scene:Scene, event:String) : void
      {
         var looperHitNode:LooperHitNode = null;
         var looperHitNodes:NodeList = scene.systemManager.getNodeList(LooperHitNode);
         looperHitNode = looperHitNodes.head;
         while(looperHitNode)
         {
            trace("Toggle Event : " + event + " on looper object : " + Id(looperHitNode.entity.get(Id)).id);
            looperHitNode.looperHit.toggleEvent(event);
            looperHitNode = looperHitNode.next;
         }
      }
      
      public static function stopSceneMotion(scene:Scene, includeLoopers:Boolean = true) : void
      {
         var motionWrapNodes:NodeList = null;
         var motionWrapNode:MotionWrapNode = null;
         var looperHitNodes:NodeList = null;
         var looperHitNode:LooperHitNode = null;
         var motionMaster:MotionMaster = scene.shellApi.player.get(MotionMaster);
         if(motionMaster)
         {
            motionWrapNodes = scene.systemManager.getNodeList(MotionWrapNode);
            motionWrapNode = motionWrapNodes.head;
            while(motionWrapNode)
            {
               trace("Removing motion layer components : " + Id(motionWrapNode.entity.get(Id)).id);
               motionWrapNode.motionWrap.stopMotion(motionWrapNode);
               motionWrapNode = motionWrapNode.next;
            }
            if(includeLoopers)
            {
               looperHitNodes = scene.systemManager.getNodeList(LooperHitNode);
               looperHitNode = looperHitNodes.head;
               while(looperHitNode)
               {
                  trace("Removing motion layer components : " + Id(looperHitNode.entity.get(Id)).id);
                  looperHitNode.looperHit.stopMotion(looperHitNode);
                  looperHitNode = looperHitNode.next;
               }
            }
         }
      }
      
      public static function restartSceneMotion(scene:Scene) : void
      {
         var motionWrapNodes:NodeList = null;
         var motionWrapNode:MotionWrapNode = null;
         var looperHitNodes:NodeList = null;
         var looperHitNode:LooperHitNode = null;
         var motionMaster:MotionMaster = scene.shellApi.player.get(MotionMaster);
         if(motionMaster)
         {
            motionWrapNodes = scene.systemManager.getNodeList(MotionWrapNode);
            looperHitNodes = scene.systemManager.getNodeList(LooperHitNode);
            looperHitNode = looperHitNodes.head;
            while(looperHitNode)
            {
               trace("Restoring motion layer components : " + Id(looperHitNode.entity.get(Id)).id);
               looperHitNode.looperHit.startMotion(looperHitNode.motion);
               looperHitNode = looperHitNode.next;
            }
            motionWrapNode = motionWrapNodes.head;
            while(motionWrapNode)
            {
               trace("Restoring motion layer components : " + Id(motionWrapNode.entity.get(Id)).id);
               motionWrapNode.motionWrap.startMotion(motionWrapNode);
               motionWrapNode = motionWrapNode.next;
            }
         }
      }
      
      public static function hideObstacles(raceSegmentCreator:RaceSegmentCreator, obstacles:Vector.<String>) : void
      {
         var display:Display = null;
         var looper:Looper = null;
         var obstacle:Entity = null;
         var obstaclePool:Vector.<Entity> = undefined;
         var spatial:* = null;
         var threshold:* = null;
         var outter:Number = NaN;
         var inner:Number = NaN;
         for(outter = 0; outter < obstacles.length; )
         {
            obstaclePool = raceSegmentCreator._pool.getPool(obstacles[outter]);
            if(obstaclePool)
            {
               for(inner = 0; inner < obstaclePool.length; )
               {
                  obstacle = obstaclePool[inner];
                  looper = obstacle.get(Looper);
                  looper.linkedToTiles = false;
                  display = looper.visualEntity.get(Display);
                  display.visible = false;
                  inner++;
               }
            }
            outter++;
         }
      }
      
      public static function startObstacles(scene:Scene, raceSegmentCreator:RaceSegmentCreator, obstacles:Vector.<String>) : void
      {
         var looper:* = null;
         var motion:Motion = null;
         var obstacle:Entity = null;
         var obstaclePool:Vector.<Entity> = undefined;
         var spatial:Spatial = null;
         var threshold:Threshold = null;
         var outter:Number = NaN;
         var inner:Number = NaN;
         var motionMaster:MotionMaster = scene.shellApi.player.get(MotionMaster);
         for(outter = 0; outter < obstacles.length; )
         {
            obstaclePool = raceSegmentCreator._pool.getPool(obstacles[outter]);
            if(obstaclePool)
            {
               for(inner = 0; inner < obstaclePool.length; )
               {
                  obstacle = obstaclePool[inner];
                  motion = obstacle.get(Motion);
                  motion.velocity = motionMaster.velocity;
                  motion.minVelocity = new Point(0,0);
                  motion.maxVelocity = motionMaster.maxVelocity;
                  motion.acceleration = motionMaster.acceleration;
                  spatial = obstacle.get(Spatial);
                  threshold = new Threshold("y",">=");
                  threshold.threshold = spatial.height;
                  threshold.entered.addOnce(Command.create(summonObstacle,scene,obstacle));
                  obstacle.add(threshold);
                  inner++;
               }
            }
            outter++;
         }
      }
      
      public static function summonObstacle(scene:Scene, obstacle:Entity) : void
      {
         var spatial:Spatial = obstacle.get(Spatial);
         spatial.y = 50;
         var motion:Motion = obstacle.get(Motion);
         motion.velocity = new Point(0,0);
         motion.minVelocity = new Point(0,0);
         motion.maxVelocity = new Point(0,0);
         motion.acceleration = new Point(0,0);
         motion.previousY = 0;
         motion.y = 50;
         var looper:Looper = obstacle.get(Looper);
         looper.firstLinkCheck = true;
         if(scene is SkyChase)
         {
            SkyChase(scene).smokePuffGroup.poofAt(obstacle,0.5,true,Command.create(dropObstacle,scene,obstacle),true);
         }
         else
         {
            QuestGame(scene).gameClass.summonObstacle(obstacle,Command.create(dropObstacle,scene,obstacle));
         }
      }
      
      public static function dropObstacle(scene:Scene, obstacle:Entity) : void
      {
         if(scene is QuestGame && !QuestGame(scene).gameClass.playing)
         {
            return;
         }
         trace("drop obstacle");
         var dropVelocity:Number = 600;
         var motionXML:XML = scene.getData("motionMaster.xml");
         if(motionXML && motionXML.dropVelocity)
         {
            dropVelocity = Number(motionXML.dropVelocity);
         }
         var spatial:Spatial = obstacle.get(Spatial);
         spatial.x = spatial.x - 0.5 * spatial.width;
         spatial.y = -spatial.height;
         var motion:Motion = obstacle.get(Motion);
         motion.acceleration = new Point(0,0);
         motion.maxVelocity = new Point(0,Infinity);
         motion.velocity = new Point(0,dropVelocity);
         motion.y = -spatial.height;
         var looper:Looper = obstacle.get(Looper);
         var display:Display = looper.visualEntity.get(Display);
         display.visible = true;
         var visualSpatial:Spatial = looper.visualEntity.get(Spatial);
         var threshold:Threshold = obstacle.get(Threshold);
         threshold.property = "y";
         threshold.operator = ">=";
         threshold._firstCheck = true;
         threshold.threshold = scene.shellApi.viewportHeight + visualSpatial.height;
         threshold.entered.addOnce(Command.create(stopObstacle,scene,obstacle));
      }
      
      public static function stopObstacle(scene:Scene, obstacle:Entity) : void
      {
         var spatial:Spatial = obstacle.get(Spatial);
         spatial.x = -356;
         spatial.y = -410;
         var looper:Looper = obstacle.get(Looper);
         var display:Display = looper.visualEntity.get(Display);
         display.visible = false;
         var motionMaster:MotionMaster = scene.shellApi.player.get(MotionMaster);
         var motion:Motion = obstacle.get(Motion);
         motion.y = -410;
         motion.previousY = -410;
         motion.lastVelocity = new Point(0,0);
         motion.velocity = motionMaster.velocity;
         motion.maxVelocity = motionMaster.maxVelocity;
         motion.acceleration = motionMaster.acceleration;
         var threshold:Threshold = obstacle.get(Threshold);
         threshold.property = "y";
         threshold.operator = ">=";
         threshold._firstCheck = true;
         threshold.threshold = spatial.height;
         threshold.entered.add(Command.create(summonObstacle,scene,obstacle));
         var sleep:Sleep = obstacle.get(Sleep);
         sleep.sleeping = true;
      }
   }
}

