package game.scenes.virusHunter.videoStore
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Salute;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class VideoStore extends PlatformerGameScene
   {
      
      private var _popcornSound:Entity;
      
      private var _popcorn:Entity;
      
      private var _savedBDSignal:Signal;
      
      private var _virusEvents:VirusHunterEvents;
      
      private var _beadString1:Entity;
      
      private var _beadString2:Entity;
      
      private var _beadString3:Entity;
      
      private var _beadString4:Entity;
      
      private var _beadString5:Entity;
      
      private var _beadString6:Entity;
      
      private var _backRoomDoor:Entity;
      
      private var _tv1:Entity;
      
      private var _tv2:Entity;
      
      private var _tv3:Entity;
      
      public function VideoStore()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/videoStore/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var i:uint = 0;
         var entity:Entity = new Entity();
         var audio:Audio = new Audio();
         audio.play("music/vh_video_romantic_loop.mp3",true,["position","music"]);
         entity.add(audio);
         entity.add(new Spatial(205,282));
         entity.add(new AudioRange(500,0.03,1,Quad.easeIn));
         entity.add(new Id("soundSource"));
         super.addEntity(entity);
         entity = new Entity();
         audio = new Audio();
         audio.play("music/vh_video_action_loop.mp3",true,["position","music"]);
         entity.add(audio);
         entity.add(new Spatial(891,282));
         entity.add(new AudioRange(380,0.01,0.5,Quad.easeIn));
         entity.add(new Id("soundSource2"));
         super.addEntity(entity);
         entity = new Entity();
         audio = new Audio();
         audio.play("music/vh_video_strange_loop.mp3",true,["position",undefined,"music"]);
         entity.add(audio);
         entity.add(new Spatial(1710,282));
         entity.add(new AudioRange(660,0.01,0.75,Quad.easeIn));
         entity.add(new Id("soundSource3"));
         super.addEntity(entity);
         super.loaded();
         _virusEvents = new VirusHunterEvents();
         _backRoomDoor = super.getEntityById("door2");
         var videoStoreClerk:Entity = super.getEntityById("npc");
         super.convertToBitmapSprite(super._hitContainer["desk"],null,true);
         DisplayUtils.moveToOverUnder(super._hitContainer["desk"],Display(videoStoreClerk.get(Display)).displayObject);
         super._hitContainer.setChildIndex(super.player.get(Display).displayObject,super._hitContainer.numChildren - 1);
         if(super.shellApi.checkEvent("used_badge") == false)
         {
            _savedBDSignal = SceneInteraction(_backRoomDoor.get(SceneInteraction)).reached;
            SceneInteraction(_backRoomDoor.get(SceneInteraction)).reached = new Signal();
            SceneInteraction(_backRoomDoor.get(SceneInteraction)).reached.add(reachedDoor);
         }
         else
         {
            super.removeEntity(videoStoreClerk);
            SceneInteraction(_backRoomDoor.get(SceneInteraction)).reached.add(shakeBeadDoor);
         }
         _popcorn = TimelineUtils.convertClip(super._hitContainer["popCorn"],this);
         _popcorn.add(new Display(super._hitContainer["popCorn"]));
         _popcorn.add(new Spatial(super._hitContainer["popCorn"].x,super._hitContainer["popCorn"].y));
         var popcornInt:Interaction = InteractionCreator.addToEntity(_popcorn,["down"]);
         popcornInt.down.add(clickPopcorn);
         var tip:Entity = ToolTipCreator.create("click",super._hitContainer["popCorn"].x,super._hitContainer["popCorn"].y);
         EntityUtils.addParentChild(tip,_popcorn);
         this.addEntity(tip);
         for(i = 1; i <= 6; )
         {
            this["_beadString" + i] = TimelineUtils.convertClip(super._hitContainer["string" + i],this);
            i++;
         }
         for(i = 1; i <= 3; )
         {
            this["_tv" + i] = TimelineUtils.convertAllClips(super._hitContainer["tv" + i],this["_tv" + i],this);
            i++;
         }
         super.shellApi.eventTriggered.add(handleEventTriggered);
         if(super.shellApi.checkHasItem("pdcIdBadge") && !super.shellApi.checkEvent("used_badge"))
         {
            SceneInteraction(super.getEntityById("npc").get(SceneInteraction)).reached = new Signal();
            SceneInteraction(super.getEntityById("npc").get(SceneInteraction)).reached.add(clerkReached);
         }
      }
      
      private function clickPopcorn($entity:*) : void
      {
         var audio:Audio = null;
         var timeline:Timeline = $entity.get(Timeline);
         timeline.paused = false;
         if(_popcornSound == null)
         {
            _popcornSound = new Entity();
            audio = new Audio();
            audio.play("effects/popcorn.mp3",false,["position","music"]);
            _popcornSound.add(audio);
            _popcornSound.add(new Spatial(602,423));
            _popcornSound.add(new AudioRange(500,0.03,1,Quad.easeIn));
            _popcornSound.add(new Id("soundSource"));
            super.addEntity(_popcornSound);
         }
         else
         {
            Audio(_popcornSound.get(Audio)).stop("effects/popcorn.mp3");
            Audio(_popcornSound.get(Audio)).play("effects/popcorn.mp3",false,["position","music"]);
         }
      }
      
      private function shakeBeadDoor($interactor:Entity, $interacted:Entity) : void
      {
         var i:uint = 0;
         for(i = 1; i <= 6; )
         {
            Timeline(this["_beadString" + i].get(Timeline)).gotoAndPlay(13 - i * 2);
            i++;
         }
      }
      
      private function reachedDoor($interactor:Entity, $interacted:Entity) : void
      {
         Dialog(super.getEntityById("npc").get(Dialog)).sayById("noEntry");
      }
      
      private function clerkClicked($entity:Entity) : void
      {
         if(super.shellApi.checkEvent("talkedToClerk") == false)
         {
         }
      }
      
      private function clerkReached($entity1:Entity, $entity2:Entity) : void
      {
         trace("clerk reached!");
         super.shellApi.triggerEvent("showBadge");
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var backRoomDoor:Entity = null;
         var npc:Entity = null;
         var charGroup:CharacterGroup = null;
         switch(event)
         {
            case "showBadge":
               if(this.shellApi.checkEvent("used_badge"))
               {
                  return;
               }
               CharUtils.moveToTarget(super.player,400,super.sceneData.bounds.bottom,false,showBadge);
               backRoomDoor = super.getEntityById("door2");
               SceneInteraction(backRoomDoor.get(SceneInteraction)).reached = _savedBDSignal;
               SceneInteraction(backRoomDoor.get(SceneInteraction)).reached.add(shakeBeadDoor);
               SceneUtil.lockInput(this,true);
               break;
            case "used_badge":
               npc = super.getEntityById("npc");
               charGroup = super.getGroupById("characterGroup") as CharacterGroup;
               charGroup.addFSM(npc);
               Sleep(npc.get(Sleep)).ignoreOffscreenSleep = true;
               Sleep(npc.get(Sleep)).sleeping = false;
               super._hitContainer.setChildIndex(npc.get(Display).displayObject,super._hitContainer.numChildren - 1);
               CharUtils.moveToTarget(npc,757,525,false,npcReachedTarget);
               SceneUtil.lockInput(this,false);
         }
      }
      
      private function showBadge(e:Entity) : void
      {
         Dialog(super.getEntityById("npc").get(Dialog)).sayById("seenBadge");
         CharUtils.setDirection(super.player,true);
         CharUtils.setAnim(super.player,Salute,false);
      }
      
      private function npcReachedTarget($entity:Entity) : void
      {
         Display($entity.get(Display)).visible = false;
         shakeBeadDoor(null,null);
         var backRoomDoor:Entity = super.getEntityById("door2");
         Audio(backRoomDoor.get(Audio)).playCurrentAction("doorOpened");
      }
   }
}

