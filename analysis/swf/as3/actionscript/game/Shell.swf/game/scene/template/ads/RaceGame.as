package game.scene.template.ads
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.collider.WallCollider;
   import game.components.motion.Destination;
   import game.components.motion.MotionControl;
   import game.components.motion.Threshold;
   import game.components.timeline.Timeline;
   import game.creators.scene.HitCreator;
   import game.data.TimedEvent;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.scene.hit.MoverHitData;
   import game.nodes.entity.character.NpcNode;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.custom.questGame.QuestGame;
   import game.systems.motion.ThresholdSystem;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class RaceGame extends DisplayGroup
   {
      
      private var _winDistance:int;
      
      private var _chaseDist:int;
      
      private var _avatarWinPhrase:String;
      
      private var _winNPC:String;
      
      private var _winNPCPhrase:String;
      
      private var _winDelay:int = 0;
      
      private var _NPCSpeakDelay:int;
      
      private var _avatarSpeakDelay:int = 0;
      
      private var _scene:Group;
      
      private var _dist:Number;
      
      private var _follower:Entity;
      
      private var _chaserSpeed:int;
      
      private var _chaserPrefix:String = "chaser";
      
      private var _chaserClipEntity:Entity;
      
      private var _ignorePlatforms:Boolean = false;
      
      private var _ignoreWalls:Boolean = false;
      
      private var _npcIgnorePlatforms:String;
      
      private var _npcIgnoreWalls:String;
      
      private var _item:String;
      
      private var _winNPCAction:String;
      
      private var _winNPCForAction:String;
      
      private var _winNPCActionParam:String;
      
      private var _winNPCActionDelay:int = 0;
      
      public function RaceGame(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "RaceGame";
      }
      
      override public function destroy() : void
      {
         super.groupContainer = null;
         super.destroy();
      }
      
      public function setupGame(group:DisplayGroup, xml:XML, hitContainer:DisplayObjectContainer) : void
      {
         var lookData:LookData = null;
         var lookAspect:LookAspectData = null;
         _scene = group;
         this.groupPrefix = group.groupPrefix;
         this.container = group.container;
         this.groupContainer = hitContainer;
         parseXML(xml);
         getLeftMostEntity();
         if(!group.getSystem(ThresholdSystem))
         {
            group.addSystem(new ThresholdSystem());
         }
         if(_item)
         {
            lookData = new LookData();
            lookAspect = new LookAspectData("item",_item);
            lookData.applyAspect(lookAspect);
            SkinUtils.applyLook(_scene.shellApi.player,lookData,false);
         }
      }
      
      private function parseXML(xml:XML) : void
      {
         var chaserClip:MovieClip = null;
         var i:int = 0;
         var child:DisplayObjectContainer = null;
         var clip:MovieClip = null;
         var pos:int = 0;
         var id:String = null;
         var xpos:int = 0;
         var hitCreator:HitCreator = null;
         var audioGroup:AudioGroup = null;
         var velocity:Number = NaN;
         var moverHitData:MoverHitData = null;
         var bouncyHit:Entity = null;
         var platformHit:Entity = null;
         var hitContainer:MovieClip = MovieClip(PlatformerGameScene(_scene).hitContainer);
         _winDistance = int(xml.winDistance);
         _chaseDist = int(xml.chaseDistance);
         _chaserSpeed = int(xml.npcSpeed);
         if(xml.hasOwnProperty("chaserSpeed"))
         {
            _chaserSpeed = int(xml.chaserSpeed);
         }
         if(xml.hasOwnProperty("winPhrase"))
         {
            _avatarWinPhrase = xml.winPhrase;
            _avatarSpeakDelay = int(xml.winPhrase.attribute("delay"));
         }
         if(xml.hasOwnProperty("winNPCPhrase"))
         {
            _winNPCPhrase = xml.winNPCPhrase;
            _winNPC = xml.winNPCPhrase.attribute("npc");
            _NPCSpeakDelay = int(xml.winNPCPhrase.attribute("delay"));
         }
         if(xml.hasOwnProperty("winDelay"))
         {
            _winDelay = int(xml.winDelay);
         }
         if(xml.hasOwnProperty("chaserPrefix"))
         {
            _chaserPrefix = xml.chaserPrefix;
         }
         if(xml.hasOwnProperty("chaserClip"))
         {
            chaserClip = hitContainer[xml.chaserClip];
            if(chaserClip)
            {
               _chaserClipEntity = TimelineUtils.convertClip(chaserClip,_scene);
               _chaserClipEntity.add(new Spatial(chaserClip.x,chaserClip.y));
               _chaserClipEntity.add(new Display(chaserClip,hitContainer));
               _chaserClipEntity.add(new Motion());
               _chaserClipEntity.add(new Sleep(false,true));
               _chaserClipEntity.get(Timeline).play();
            }
         }
         if(xml.hasOwnProperty("chaserIgnorePlatforms"))
         {
            _ignorePlatforms = xml.chaserIgnorePlatforms == "true";
         }
         if(xml.hasOwnProperty("chaserIgnoreWalls"))
         {
            _ignoreWalls = xml.chaserIgnoreWalls == "true";
         }
         if(xml.hasOwnProperty("npcIgnorePlatforms"))
         {
            _npcIgnorePlatforms = xml.npcIgnorePlatforms;
         }
         if(xml.hasOwnProperty("npcIgnoreWalls"))
         {
            _npcIgnoreWalls = xml.npcIgnoreWalls;
         }
         if(xml.hasOwnProperty("item"))
         {
            _item = xml.item;
         }
         if(xml.hasOwnProperty("winNPCAction"))
         {
            _winNPCAction = xml.winNPCAction;
            _winNPCForAction = xml.winNPCAction.attribute("npc");
            _winNPCActionParam = xml.winNPCAction.attribute("param");
            _winNPCActionDelay = int(xml.winNPCAction.attribute("delay"));
         }
         for(i = hitContainer.numChildren - 1; i != -1; )
         {
            child = DisplayObjectContainer(hitContainer.getChildAt(i));
            if(child is MovieClip)
            {
               clip = MovieClip(child);
               pos = clip.name.indexOf("_");
               if(pos != -1)
               {
                  id = clip.name.substr(pos + 1);
                  xpos = id.indexOf("x");
                  if(xpos != -1)
                  {
                     clip.x = Number(id.substr(0,xpos));
                     clip.y = Number(id.substr(xpos + 1));
                  }
                  hitCreator = new HitCreator();
                  hitCreator.showHits = true;
                  audioGroup = _scene.getGroupById("audioGroup") as AudioGroup;
                  if(clip.name.substr(0,5) == "shoot")
                  {
                     hitCreator.createHit(clip,"hazard",null,_scene);
                  }
                  else if(clip.name.substr(0,1) == "b")
                  {
                     velocity = Number(clip.name.substr(1,pos - 1));
                     moverHitData = new MoverHitData();
                     moverHitData.velocity = new Point(0,-velocity);
                     if(clip.totalFrames != 1)
                     {
                        moverHitData.animate = true;
                        moverHitData.timeline = TimelineUtils.convertClip(clip,_scene);
                     }
                     bouncyHit = hitCreator.createHit(clip,"bounce",moverHitData,_scene);
                     bouncyHit.add(new Id("bouncehit"));
                     hitCreator.addHitSoundsToEntity(bouncyHit,audioGroup.audioData,_scene.shellApi);
                  }
                  else if(clip.name.substr(0,3) == "obs")
                  {
                     platformHit = hitCreator.createHit(clip,"platformTop",null,_scene);
                     platformHit.add(new Id("platformhit"));
                     hitCreator.createHit(clip,"wall",null,_scene);
                     hitCreator.addHitSoundsToEntity(platformHit,audioGroup.audioData,_scene.shellApi);
                  }
               }
            }
            i--;
         }
      }
      
      private function getLeftMostEntity() : void
      {
         var entity:Entity = null;
         var chaseEntity:Entity = null;
         var threshold:Threshold = null;
         var npcNode:NpcNode = null;
         var dist:Number = 10000000;
         var npcList:NodeList = _scene.systemManager.getNodeList(NpcNode);
         npcNode = npcList.head;
         while(npcNode)
         {
            entity = npcNode.entity;
            if(entity.get(Spatial).x < dist && entity.get(Display).displayObject.processed != true)
            {
               if(entity.get(Id).id.indexOf(_chaserPrefix) == -1)
               {
                  entity.get(Display).displayObject.processed = true;
               }
               else
               {
                  chaseEntity = npcNode.entity;
                  dist = Number(chaseEntity.get(Spatial).x);
               }
            }
            npcNode = npcNode.next;
         }
         if(_chaserClipEntity && !_chaserClipEntity.get(Display).displayObject.processed)
         {
            chaseEntity = _chaserClipEntity;
         }
         if(chaseEntity)
         {
            _follower = chaseEntity;
            _follower.get(Display).displayObject.processed = true;
            threshold = new Threshold("x",">",_follower,_chaseDist);
            threshold.entered.add(triggerChase);
         }
         else
         {
            chaseEntity = new Entity().add(new Spatial(_winDistance,0));
            _scene.addEntity(chaseEntity);
            threshold = new Threshold("x",">",chaseEntity,0);
            threshold.entered.add(triggerWin);
         }
         _scene.shellApi.player.add(threshold);
      }
      
      private function triggerWin() : void
      {
         trace("RaceGame win: " + _winDelay);
         if(_avatarWinPhrase != null)
         {
            if(_avatarSpeakDelay == 0)
            {
               playerSpeak();
            }
            else
            {
               SceneUtil.addTimedEvent(_scene,new TimedEvent(_avatarSpeakDelay,1,playerSpeak));
            }
         }
         if(_winNPCPhrase != null)
         {
            if(_NPCSpeakDelay == 0)
            {
               npcSpeak();
            }
            else
            {
               SceneUtil.addTimedEvent(_scene,new TimedEvent(_NPCSpeakDelay,1,npcSpeak));
            }
         }
         if(_winNPCAction != null)
         {
            if(_winNPCActionDelay == 0)
            {
               npcAction();
            }
            else
            {
               SceneUtil.addTimedEvent(_scene,new TimedEvent(_winNPCActionDelay,1,npcAction));
            }
         }
         stopAllCharacters();
         if(_winDelay == 0)
         {
            QuestGame(_scene).loadWinPopup();
         }
         else
         {
            SceneUtil.addTimedEvent(_scene,new TimedEvent(_winDelay,1,QuestGame(_scene).loadWinPopup));
         }
      }
      
      private function npcSpeak() : void
      {
         _scene.getEntityById(_winNPC).get(Dialog).say(_winNPCPhrase);
      }
      
      private function playerSpeak() : void
      {
         _scene.shellApi.player.get(Dialog).say(_avatarWinPhrase);
      }
      
      private function triggerChase() : void
      {
         var destination:Destination = null;
         var overlap:int = 0;
         if(_chaserClipEntity)
         {
            _chaserClipEntity.get(Motion).velocity.x = _chaserSpeed;
            overlap = 0;
         }
         else
         {
            destination = CharUtils.followEntity(_follower,_scene.shellApi.player);
            destination.ignorePlatformTarget = _ignorePlatforms;
            if(_ignoreWalls)
            {
               _follower.remove(WallCollider);
            }
            _follower.get(CharacterMotionControl).maxVelocityX = _chaserSpeed;
            overlap = -100;
         }
         var threshold:Threshold = new Threshold("x",">",_scene.shellApi.player,overlap);
         threshold.entered.add(triggerCatch);
         _follower.add(threshold);
         getLeftMostEntity();
      }
      
      private function triggerCatch() : void
      {
         stopAllCharacters();
         QuestGame(_scene).loadLosePopup();
      }
      
      private function npcAction() : void
      {
         var coords:Array = null;
         var npc:Entity = null;
         var destination:Destination = null;
         var _loc4_:String = _winNPCAction;
         if("run" !== _loc4_)
         {
            trace(this," :: unrecognized win action param: " + _winNPCActionParam);
         }
         else
         {
            coords = _winNPCActionParam.split(",");
            npc = _scene.getEntityById(_winNPCForAction);
            if(npc)
            {
               destination = CharUtils.moveToTarget(npc,Number(coords[0]),Number(coords[1]),false);
               if(_winNPCForAction == _npcIgnorePlatforms)
               {
                  destination.ignorePlatformTarget = true;
               }
               if(_winNPCForAction == _npcIgnoreWalls)
               {
                  npc.remove(WallCollider);
               }
            }
            else
            {
               trace(this," :: Can\'t find entity for npcAction: " + _winNPCForAction);
            }
         }
      }
      
      private function stopAllCharacters() : void
      {
         var npcNode:NpcNode = null;
         var npcMotionControl:MotionControl = null;
         CharUtils.lockControls(_scene.shellApi.player);
         var npcList:NodeList = _scene.systemManager.getNodeList(NpcNode);
         npcNode = npcList.head;
         while(npcNode)
         {
            CharUtils.lockControls(npcNode.entity);
            npcMotionControl = npcNode.entity.get(MotionControl);
            if(npcMotionControl)
            {
               npcMotionControl.forceTarget = false;
            }
            npcNode = npcNode.next;
         }
         if(_chaserClipEntity)
         {
            _chaserClipEntity.get(Timeline).stop();
            _chaserClipEntity.get(Motion).velocity.x = 0;
         }
      }
   }
}

