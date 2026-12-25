package game.scenes.hub.tutorial
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.Emitter;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.Zone;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.character.LookData;
   import game.particles.emitter.WaterSplash;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.hub.HubEvents;
   import game.scenes.hub.shared.managers.ShardManager;
   import game.scenes.hub.town.Town;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.util.Utils;
   
   public class Tutorial extends PlatformerGameScene
   {
      
      private var _events:HubEvents;
      
      private var _splash1:Entity;
      
      private var _splash2:Entity;
      
      private var _waterContainer:Sprite;
      
      private var _splashCycle:Boolean = false;
      
      private var _shardManager:ShardManager;
      
      private var _reachedShardZone:Boolean = false;
      
      private var _enteredTapZone:Boolean = false;
      
      public function Tutorial()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/tutorial/";
         super.init(container);
      }
      
      override public function load() : void
      {
         shellApi.loadScene(Town,50,790);
      }
      
      override public function loaded() : void
      {
         _events = super.events as HubEvents;
         super.loaded();
         if(!PlatformUtils.isMobileOS)
         {
            CharacterMotionControl(super.player.get(CharacterMotionControl)).allowAutoTarget = false;
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,restoreAirControl));
         }
         setupInstructions();
         setupWater();
         setupZones();
         setupDivingBoard();
         setupFish();
         setupPilot();
         _shardManager = new ShardManager(this);
         _shardManager.addShards(super._hitContainer);
         shellApi.eventTriggered.add(onEventTriggered);
      }
      
      private function onEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "pilot_leaves")
         {
            super.shellApi.completeEvent("tutorial_started");
            CharUtils.moveToTarget(super.getEntityById("pilot"),2000,800,true);
            SceneUtil.lockInput(this);
            SceneUtil.delay(this,2.5,pilotLeft);
         }
         else if(event == "found_all_shards")
         {
            this.pilotLeft();
         }
      }
      
      private function setupPilot() : void
      {
         if(this.shellApi.checkEvent("found_all_shards"))
         {
            this.pilotLeft();
         }
      }
      
      private function pilotLeft() : void
      {
         var pilot:Entity = super.getEntityById("pilot");
         pilot.add(new Sleep(true,true));
         SceneUtil.lockInput(this,false);
      }
      
      private function setupInstructions() : void
      {
         var clip:MovieClip = null;
         var frame:int = PlatformUtils.isMobileOS ? 1 : 2;
         clip = _hitContainer["billboard_move"];
         clip.gotoAndStop(frame);
         clip.tf = TextUtils.refreshText(clip.tf,"Billy Bold");
         super.convertToBitmap(clip,1);
         clip = _hitContainer["billboard_talk"];
         clip.gotoAndStop(frame);
         clip.tf = TextUtils.refreshText(clip.tf,"Billy Bold");
         super.convertToBitmap(clip,1);
         clip = _hitContainer["billboard_jump"];
         clip.gotoAndStop(frame);
         clip.tf = TextUtils.refreshText(clip.tf,"Billy Bold");
         super.convertToBitmap(clip,1);
      }
      
      private function setupFish() : void
      {
         var cluster:MovieClip = null;
         var parent:Entity = null;
         var display:Display = null;
         var n:int = 0;
         var total:int = 2;
         for(n = 0; n < total; )
         {
            cluster = super.hitContainer["fishCluster" + (n + 1)];
            parent = new Entity();
            parent.add(new Spatial());
            display = new Display(cluster);
            display.isStatic = true;
            parent.add(display);
            parent.add(new Sleep());
            super.addEntity(parent);
            addFish(cluster.fish1,0,1,parent);
            addFish(cluster.fish2,1,-1,parent);
            n++;
         }
         super.addSystem(new FishSystem(),10);
      }
      
      private function addFish(clip:MovieClip, offset:Number, direction:Number, parent:Entity) : void
      {
         var entity:Entity = new Entity();
         entity.add(new Fish(0.03,offset,direction));
         entity.add(new Display(clip));
         entity.add(new Spatial());
         super.addEntity(entity);
         EntityUtils.addParentChild(entity,parent);
      }
      
      private function setupDivingBoard() : void
      {
         var bounceHit:Entity = super.getEntityById("bounce");
         var board:Entity = new Entity();
         var clip:MovieClip = super.hitContainer["divingBoard"];
         super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
         board.add(new Spatial());
         board.add(new Display(clip));
         super.addEntity(board);
         TimelineUtils.convertClip(clip,this,board,null,false);
         bounceHit.add(new TriggerHit(board.get(Timeline)));
         super.addSystem(new TriggerHitSystem());
      }
      
      private function setupZones() : void
      {
         var landZone:Zone = null;
         var shardZone:Zone = null;
         var tapZone:Zone = null;
         if(PlatformUtils.isMobileOS)
         {
            landZone = super.getEntityById("zoneLand").get(Zone);
            shardZone = super.getEntityById("zoneShard").get(Zone);
            tapZone = super.getEntityById("zoneTap").get(Zone);
            landZone.entered.add(handleZoneEntered);
            shardZone.entered.add(handleZoneEntered);
            tapZone.entered.add(handleZoneEntered);
         }
         else
         {
            super.removeEntity(super.getEntityById("zoneLand"));
            super.removeEntity(super.getEntityById("zoneShard"));
            super.removeEntity(super.getEntityById("zoneTap"));
         }
      }
      
      private function handleZoneEntered(zoneId:String, characterId:String) : void
      {
         var dialog:Dialog = null;
         switch(zoneId)
         {
            case "zoneTap":
               _enteredTapZone = true;
               break;
            case "zoneShard":
               _enteredTapZone = false;
               _reachedShardZone = true;
               break;
            case "zoneLand":
               if(_enteredTapZone && !_reachedShardZone)
               {
                  _enteredTapZone = false;
                  dialog = super.shellApi.player.get(Dialog);
                  dialog.say("Oh, it looks like I should tap where I want to jump.");
               }
         }
      }
      
      private function setupWater() : void
      {
         _waterContainer = new Sprite();
         super._hitContainer.addChild(_waterContainer);
         var emitter:WaterLeak = new WaterLeak();
         var sleep:Sleep = new Sleep();
         _splash1 = EmitterCreator.create(this,_waterContainer,emitter);
         _splash1.get(Spatial).x = 4160;
         _splash1.get(Spatial).y = 120;
         _splash1.add(sleep);
         sleep.zone = new Rectangle(4160,0,100,700);
         emitter.init();
         emitter = new WaterLeak();
         _splash2 = EmitterCreator.create(this,_waterContainer,emitter);
         _splash2.get(Spatial).x = 4490;
         _splash2.get(Spatial).y = 120;
         sleep = new Sleep();
         sleep.zone = new Rectangle(4490,0,100,700);
         _splash2.add(sleep);
         emitter.init();
         SceneUtil.addTimedEvent(this,new TimedEvent(0.4,0,makeSplash));
         var waterAudio:Entity = EntityUtils.createSpatialEntity(this,new MovieClip(),_hitContainer);
         var audioRange:AudioRange = new AudioRange(1000,0,0.75,Quad.easeIn);
         waterAudio.add(audioRange).add(new Audio());
         var waterPos:Spatial = waterAudio.get(Spatial);
         waterPos.x = 4300;
         waterPos.y = 700;
         Audio(waterAudio.get(Audio)).play("effects/water_fountain_01_loop.mp3",true,"position");
      }
      
      private function makeSplash() : void
      {
         var splash:WaterSplash = null;
         var splashEntity:Entity = null;
         var x:Number = 0;
         var y:Number = 684;
         if(!_splash1.sleeping && !_splashCycle)
         {
            x = 4160;
         }
         if(!_splash2.sleeping && _splashCycle)
         {
            x = 4490;
         }
         _splashCycle = !_splashCycle;
         if(x != 0)
         {
            splash = new WaterSplash();
            splashEntity = EmitterCreator.create(this,_waterContainer,splash,x,y);
            splashEntity.add(new Sleep());
            splash.init(Utils.randNumInRange(0.5,1),7062489,14805247,10);
            Emitter(splashEntity.get(Emitter)).remove = true;
            Emitter(splashEntity.get(Emitter)).removeOnSleep = true;
         }
      }
      
      private function popupReady(popup:Group) : void
      {
         SceneUtil.showHud(this);
         super.groupContainer.alpha = 1;
      }
      
      private function dropPlayer(look:LookData) : void
      {
         SkinUtils.applyLook(this.player,look);
         this.shellApi.camera.target = this.player.get(Spatial);
         CharUtils.stateDrivenOn(this.player);
         this.player.get(Motion).pause = false;
         this.player.get(Display).visible = true;
         CharacterMotionControl(super.player.get(CharacterMotionControl)).allowAutoTarget = false;
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,restoreAirControl));
      }
      
      private function restoreAirControl() : void
      {
         CharacterMotionControl(super.player.get(CharacterMotionControl)).allowAutoTarget = true;
      }
   }
}

