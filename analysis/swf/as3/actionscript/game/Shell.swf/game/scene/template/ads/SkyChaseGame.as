package game.scene.template.ads
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.audio.HitAudio;
   import game.components.entity.FlyingPlatformHealth;
   import game.components.entity.LooperCollider;
   import game.components.entity.MotionMaster;
   import game.components.entity.character.Npc;
   import game.components.hit.CurrentHit;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControlBase;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Hurt;
   import game.data.animation.entity.character.StandNinja;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.nodes.entity.character.NpcNode;
   import game.scene.template.AudioGroup;
   import game.scene.template.SceneUIGroup;
   import game.scenes.custom.questGame.QuestGame;
   import game.scenes.shrink.carGame.creators.RaceSegmentCreator;
   import game.systems.entity.LooperCollisionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.utils.LoopingSceneUtils;
   
   public class SkyChaseGame extends DisplayGroup
   {
      
      private var _scene:Scene;
      
      private var _hitContainer:DisplayObjectContainer;
      
      private var _player:Entity;
      
      private var _componentInstances:Array = [];
      
      private var _raceSegmentCreator:RaceSegmentCreator;
      
      private var _platform:Entity;
      
      private var _hudTimeline:Timeline;
      
      private var _playing:Boolean = false;
      
      private var _obstacles:Vector.<String> = new Vector.<String>();
      
      private var _item:String;
      
      private var _numHits:uint = 4;
      
      private var _platformOffsetY:Number = 105;
      
      private var _platformDepth:String = "cover";
      
      private var _waitForIntro:Boolean = false;
      
      private var _initialRotation:Number = 0;
      
      private var _initialTimeline:Timeline;
      
      private var _randomAnims:Vector.<Timeline> = new Vector.<Timeline>();
      
      private var _summonAnimCount:int = 0;
      
      private var _summonSlot:int = 0;
      
      public function SkyChaseGame()
      {
         super();
         this.id = "SkyChaseGame";
      }
      
      public function setupGame(scene:Scene, xml:XML, hitContainer:DisplayObjectContainer) : void
      {
         var hudEntity:Entity = null;
         var i:int = 0;
         var anim:MovieClip = null;
         var animEntity:Entity = null;
         _scene = scene;
         this.groupPrefix = scene.groupPrefix;
         this.container = scene.container;
         this.groupContainer = hitContainer;
         _hitContainer = hitContainer;
         parseXML(xml);
         _scene.addSystem(new ThresholdSystem());
         var data:XML = SceneUtil.mergeSharedData(_scene,"segmentPatterns.xml","ignore");
         _raceSegmentCreator = new RaceSegmentCreator();
         var audioGroup:AudioGroup = AudioGroup(_scene.getGroupById("audioGroup"));
         _raceSegmentCreator.createSegments(_scene,data,_hitContainer,audioGroup);
         setupPlayer();
         LoopingSceneUtils.setupFlyingPlayer(_scene,_initialRotation);
         var sceneUIGroup:SceneUIGroup = SceneUIGroup(scene.groupManager.getGroupById("ui"));
         var hud:MovieClip = _hitContainer["hud"];
         if(hud)
         {
            hudEntity = TimelineUtils.convertClip(hud,_scene);
            _hudTimeline = hudEntity.get(Timeline);
            _hudTimeline.gotoAndStop(0);
            sceneUIGroup.groupContainer.addChild(hud);
         }
         if(_hitContainer["progress"])
         {
            if(_hitContainer["progressBack"])
            {
               sceneUIGroup.groupContainer.addChild(_hitContainer["progressBack"]);
            }
            sceneUIGroup.groupContainer.addChild(_hitContainer["progress"]);
         }
         for(i = 1; i != 7; )
         {
            anim = _hitContainer["summon" + i];
            if(anim)
            {
               _summonAnimCount++;
               animEntity = TimelineUtils.convertClip(anim,_scene);
               animEntity.get(Timeline).gotoAndStop(0);
               animEntity.add(new Display(anim));
               animEntity.add(new Spatial(0,-100));
            }
            i++;
         }
         startGame();
         if(!_waitForIntro && _initialTimeline == null)
         {
            startFlying();
         }
         else
         {
            SceneUtil.lockInput(_scene,true);
            if(_initialTimeline)
            {
               _initialTimeline.gotoAndPlay(2);
            }
         }
      }
      
      private function parseXML(xml:XML) : void
      {
         var list:Array = null;
         var anim:Entity = null;
         var numAnims:int = 0;
         var i:int = 0;
         var timeline:Timeline = null;
         if(String(xml.platformOffsetY) != "")
         {
            _platformOffsetY = Number(xml.platformOffsetY);
         }
         if(String(xml.item) != "")
         {
            _item = String(xml.item);
         }
         if(String(xml.platformDepth) != "")
         {
            _platformDepth = String(xml.platformDepth);
         }
         if(String(xml.waitForIntro) != "")
         {
            _waitForIntro = String(xml.waitForIntro) == "true";
         }
         if(String(xml.numHits) != "")
         {
            _numHits = uint(xml.numHits);
         }
         if(String(xml.obstacles) != "")
         {
            list = String(xml.obstacles).split(",");
            for each(var obstacle:String in list)
            {
               _obstacles.push(obstacle + "Hit");
            }
         }
         if(String(xml.initialRotation) != "")
         {
            _initialRotation = Number(xml.initialRotation);
         }
         if(String(xml.initialAnim) != "")
         {
            anim = TimelineUtils.convertClip(_hitContainer[xml.initialAnim],_scene);
            if(anim)
            {
               _initialTimeline = anim.get(Timeline);
               _initialTimeline.gotoAndStop(0);
               _initialTimeline.handleLabel("ending",startFlying,false);
            }
         }
         if(String(xml.randomAnims) != "")
         {
            numAnims = int(xml.randomAnims);
            for(i = 0; i != numAnims; )
            {
               anim = TimelineUtils.convertClip(_hitContainer["anim" + (i + 1)],_scene);
               if(anim)
               {
                  timeline = anim.get(Timeline);
                  timeline.gotoAndStop(0);
                  _randomAnims.push(timeline);
                  timeline.handleLabel("ending",randomAnim,false);
               }
               i++;
            }
         }
      }
      
      private function setupPlayer() : void
      {
         var lookData:LookData = null;
         var lookAspect:LookAspectData = null;
         var avatarContainer:DisplayObjectContainer = null;
         var platformClip:MovieClip = null;
         var leg:Entity = null;
         var foot:Entity = null;
         var npcNodes:NodeList = null;
         var node:NpcNode = null;
         var npc:Entity = null;
         _player = _scene.shellApi.player;
         _player.get(Spatial).rotation = _initialRotation;
         if(_item)
         {
            lookData = new LookData();
            lookAspect = new LookAspectData("item",_item);
            lookData.applyAspect(lookAspect);
            SkinUtils.applyLook(_player,lookData,false);
         }
         _player.add(new FlyingPlatformHealth(_numHits,loseGame,gotHit));
         LoopingSceneUtils.setupPlayer(_scene,"motionMaster.xml",null,_hitContainer["progress"]);
         var clip:MovieClip = _hitContainer["flyingPlatform"];
         if(clip)
         {
            clip.y = _platformOffsetY;
            clip.x = 0;
            avatarContainer = Display(_player.get(Display)).displayObject;
            switch(_platformDepth)
            {
               case "stand":
                  platformClip = MovieClip(avatarContainer.addChildAt(clip,0));
                  break;
               case "straddle":
                  platformClip = MovieClip(avatarContainer.addChildAt(clip,6));
                  leg = CharUtils.getPart(_player,"leg2");
                  leg.get(Display).visible = false;
                  foot = CharUtils.getPart(_player,"foot2");
                  foot.get(Display).visible = false;
                  break;
               case "cover":
               default:
                  platformClip = MovieClip(avatarContainer.addChild(clip));
                  DisplayUtils.moveToTop(avatarContainer);
            }
            _platform = EntityUtils.createSpatialEntity(_scene,platformClip,avatarContainer);
            TimelineUtils.convertClip(platformClip,_scene,_platform);
            _platform.get(Spatial).rotation = _initialRotation;
            npcNodes = _scene.systemManager.getNodeList(NpcNode);
            node = npcNodes.head;
            while(node)
            {
               npc = node.entity;
               npc.get(Npc).ignoreDepth = true;
               npc.add(new LooperCollider(hitNPC));
               npc.add(new Motion());
               npc.add(new CurrentHit());
               npc.add(new HitAudio());
               CharUtils.setAnim(npc,StandNinja);
               npc.get(Spatial).rotation = _initialRotation;
               switch(_platformDepth)
               {
                  case "stand":
                     DisplayUtils.moveToOverUnder(npc.get(Display).displayObject,avatarContainer,true);
                     break;
                  case "straddle":
                     DisplayUtils.moveToOverUnder(npc.get(Display).displayObject,avatarContainer,true);
                     leg = CharUtils.getPart(npc,"leg2");
                     leg.get(Display).visible = false;
                     foot = CharUtils.getPart(npc,"foot2");
                     foot.get(Display).visible = false;
               }
               node = node.next;
            }
         }
      }
      
      private function startGame() : void
      {
         LoopingSceneUtils.hideObstacles(_raceSegmentCreator,_obstacles);
         LoopingSceneUtils.createMotion(_scene,true,winGame);
         LoopingSceneUtils.stopSceneMotion(_scene);
      }
      
      public function startFlying() : void
      {
         var inputSpatial:Spatial = null;
         var followTarget:FollowTarget = null;
         var playerSpatial:Spatial = null;
         var npcNodes:NodeList = null;
         var node:NpcNode = null;
         var npc:Entity = null;
         if(!_playing)
         {
            _playing = true;
            SceneUtil.lockInput(_scene,false);
            LoopingSceneUtils.triggerLayers(_scene);
            LoopingSceneUtils.triggerObstacles(_scene);
            LoopingSceneUtils.startObstacles(_scene,_raceSegmentCreator,_obstacles);
            LoopingSceneUtils.startFlyingPlayer(_scene,_componentInstances);
            inputSpatial = _scene.shellApi.inputEntity.get(Spatial);
            followTarget = new FollowTarget(inputSpatial,0.05);
            followTarget.properties = new <String>["x"];
            followTarget.allowXFlip = true;
            _player.add(followTarget);
            playerSpatial = _player.get(Spatial);
            npcNodes = _scene.systemManager.getNodeList(NpcNode);
            node = npcNodes.head;
            while(node)
            {
               npc = node.entity;
               followTarget = new FollowTarget(playerSpatial);
               followTarget.offset = new Point(npc.get(Spatial).x - playerSpatial.x,0);
               npc.add(followTarget);
               node = node.next;
            }
            if(_randomAnims.length != 0)
            {
               randomAnim();
            }
         }
      }
      
      private function hitNPC(id:String) : void
      {
         _player.get(FlyingPlatformHealth).npcHit = true;
         var npc:Entity = _scene.getEntityById(id);
         CharUtils.setAnim(npc,Hurt);
         npc.get(Timeline).handleLabel("ending",Command.create(returnToStand,npc),false);
      }
      
      private function returnToStand(npc:Entity) : void
      {
         CharUtils.setAnim(npc,StandNinja);
         if(_player.get(FlyingPlatformHealth).calculateHits(true))
         {
            loseGame();
         }
      }
      
      private function randomAnim() : void
      {
         var num:int = Math.floor(_randomAnims.length * Math.random());
         _randomAnims[num].gotoAndPlay(2);
      }
      
      private function gotHit(health:int) : void
      {
         if(_hudTimeline)
         {
            _hudTimeline.gotoAndStop(_numHits - health);
         }
      }
      
      public function summonObstacle(obstacle:Entity, callback:Function) : void
      {
         var entity:Entity = null;
         if(_playing)
         {
            if(_summonAnimCount == 0)
            {
               SceneUtil.addTimedEvent(_scene,new TimedEvent(0.05,1,callback));
            }
            else
            {
               _summonSlot = _summonSlot % _summonAnimCount + 1;
               entity = _scene.getEntityById("summon" + _summonSlot);
               entity.get(Spatial).x = obstacle.get(Spatial).x;
               entity.get(Spatial).y = obstacle.get(Spatial).y;
               entity.get(Timeline).gotoAndPlay(1);
               entity.get(Timeline).handleLabel("ending",callback,true);
            }
         }
      }
      
      private function endGame() : void
      {
         _playing = false;
         LoopingSceneUtils.stopSceneMotion(_scene,true);
         _player.remove(FollowTarget);
         _player.remove(MotionControlBase);
         CharUtils.lockControls(_player);
         MotionUtils.zeroMotion(_player);
         _scene.removeSystemByClass(LooperCollisionSystem);
      }
      
      private function loseGame() : void
      {
         if(_playing)
         {
            endGame();
            QuestGame(_scene).loadLosePopup();
         }
      }
      
      private function winGame() : void
      {
         var motionMaster:MotionMaster = null;
         if(_playing)
         {
            motionMaster = _scene.shellApi.player.get(MotionMaster);
            trace("SkyChaseGame: final goal distance: x: " + motionMaster.distanceX + " y: " + motionMaster.distanceY);
            endGame();
            QuestGame(_scene).loadWinPopup();
         }
      }
      
      public function get playing() : Boolean
      {
         return _playing;
      }
   }
}

import game.data.animation.entity.character.Hurt;
import game.data.animation.entity.character.StandNinja;

Hurt;
StandNinja;

