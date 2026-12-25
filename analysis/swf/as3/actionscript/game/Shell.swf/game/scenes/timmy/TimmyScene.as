package game.scenes.timmy
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.animation.FSMControl;
   import game.components.audio.HitAudio;
   import game.components.entity.Children;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.hit.Bounce;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.BitmapTimeline;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineMaster;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.ParamList;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Dizzy;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.WaveFront;
   import game.nodes.entity.character.NpcNode;
   import game.particles.emitter.SwarmingFlies;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.timmy.shared.popups.DetectiveLogPopup;
   import game.systems.entity.character.CharacterDepthSystem;
   import game.systems.hit.BounceHitSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.render.PlatformDepthCollisionSystem;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.easing.Quartic;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class TimmyScene extends PlatformerGameScene
   {
      
      protected var _total:Entity;
      
      protected var _events:TimmyEvents;
      
      protected var _audioGroup:AudioGroup;
      
      protected var _characterGroup:CharacterGroup;
      
      protected var _itemGroup:ItemGroup;
      
      protected var _totalDistraction:Boolean = false;
      
      protected var _trashBounce:Bounce;
      
      private var _stinkTimeline:Timeline;
      
      private var _stinkSequence:BitmapSequence;
      
      private var blinkTimers:Vector.<TimedEvent> = new Vector.<TimedEvent>(0);
      
      protected const TRIGGER:String = "trigger";
      
      protected const TRIGGER_OUT:String = "trigger_out";
      
      protected const BLINK:String = "blink";
      
      protected const TIRE:String = "tire";
      
      private const BACK:String = "back";
      
      private const FRONT:String = "front";
      
      private const PANTS:String = "pants";
      
      private const TIMMYS_HOUSE:String = "TimmysHouse";
      
      private const CLINK:String = "clink";
      
      private const CLIP:String = "clip";
      
      private const DROP:String = "drop";
      
      private const DROP_BOX:String = "drop_box";
      
      private const EAT:String = "eat";
      
      private const GRAB:String = "grab";
      
      private const HINGE:String = "hinge";
      
      private const HIT:String = "hit";
      
      private const KNOCK:String = "knock";
      
      private const PANT:String = "pant";
      
      private const PEDAL:String = "pedal";
      
      private const SING:String = "sing";
      
      private const SLAP:String = "slap";
      
      private const STRUGGLE:String = "struggle";
      
      private const DRIVE:String = "drive";
      
      private const STINK_TIMELINE_PATH:String = "scenes/timmy/shared/stinkTimeline.swf";
      
      private const AUDIO_RANGE_DEFAULT:int = 1000;
      
      public function TimmyScene()
      {
         super();
      }
      
      override public function destroy() : void
      {
         var timer:TimedEvent = null;
         this.shellApi.removeEvent("total_present");
         shellApi.eventTriggered.remove(eventTriggered);
         while(blinkTimers.length > 0)
         {
            timer = blinkTimers.pop();
            timer.stop();
            timer = null;
         }
         blinkTimers = null;
         if(_stinkSequence != null)
         {
            _stinkSequence.destroy();
         }
         _stinkSequence = null;
         _stinkTimeline = null;
         super.destroy();
      }
      
      override public function loaded() : void
      {
         _events = shellApi.islandEvents as TimmyEvents;
         _audioGroup = getGroupById("audioGroup") as AudioGroup;
         _characterGroup = getGroupById("characterGroup") as CharacterGroup;
         _itemGroup = getGroupById("itemGroup") as ItemGroup;
         if(getSystem(PlatformDepthCollisionSystem))
         {
            removeSystemByClass(PlatformDepthCollisionSystem);
            addSystem(new CharacterDepthSystem());
         }
         shellApi.eventTriggered.add(eventTriggered);
         this.addSystem(new BounceHitSystem());
         setupNpcStepAudio();
         setupTotal();
         setupTrash();
         super.loaded();
      }
      
      private function setupTotal() : void
      {
         var fsmControl:FSMControl = null;
         var displayObject:MovieClip = null;
         var playerSpatial:Spatial = null;
         var totalSpatial:Spatial = null;
         _total = getEntityById("total");
         if(_total)
         {
            if(!_total.get(FSMControl))
            {
               _characterGroup.addFSM(_total);
            }
            fsmControl = _total.get(FSMControl);
            fsmControl.removeState("jump");
            displayObject = Display(_total.get(Display)).displayObject as MovieClip;
            displayObject.mouseChildren = false;
            displayObject.mouseEnabled = false;
            _total.remove(SceneInteraction);
            ToolTipCreator.removeFromEntity(_total);
            if(shellApi.sceneName != "TimmysHouse" || shellApi.checkEvent("total_following"))
            {
               if(shellApi.checkEvent("total_following"))
               {
                  this.setHideTotal(false);
                  playerSpatial = player.get(Spatial);
                  totalSpatial = _total.get(Spatial);
                  totalSpatial.x = playerSpatial.x;
                  totalSpatial.x += playerSpatial.scaleX < 0 ? -100 : 100;
                  CharUtils.faceTargetEntity(_total,player);
                  this.totalFollow();
               }
               else
               {
                  setHideTotal(true);
               }
            }
            else if(shellApi.sceneName == "TimmysHouse")
            {
               this.setHideTotal(false);
               this.shellApi.completeEvent("total_present");
            }
         }
      }
      
      protected function eventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dialog:Dialog = player.get(Dialog);
         if(event == "call_total")
         {
            if(!(shellApi.checkEvent("freed_rollo") && !shellApi.checkEvent("freed_total")))
            {
               if(!this.shellApi.checkEvent("total_present"))
               {
                  this.callTotalOver();
               }
            }
            else
            {
               dialog.sayById("free_total");
            }
         }
         else if(event == "use_treats")
         {
            this.feedTotalAndThen(this.totalFollow);
         }
         else if(event == "use_bonbons")
         {
            this.feedTotalAndThen(this.totalDance);
         }
         else if(event.indexOf("hasItem_") != -1 && !shellApi.checkEvent("chase_complete"))
         {
            checkForAssembledParts(event);
         }
         else if(event == "got_detective_log_page_9" && !shellApi.checkEvent("chase_complete"))
         {
            checkForAssembledParts(event);
         }
      }
      
      protected function setupNpcStepAudio() : void
      {
         var npcNode:NpcNode = null;
         var npc:Entity = null;
         var timeline:Timeline = null;
         var id:Id = null;
         var blink:Entity = null;
         var blinkTimer:TimedEvent = null;
         var children:Children = null;
         var npcNodes:NodeList = systemManager.getNodeList(NpcNode);
         npcNode = npcNodes.head;
         while(npcNode)
         {
            npc = npcNode.entity;
            if(npc.get(Character))
            {
               id = npc.get(Id);
               _characterGroup.addAudio(npc);
               npc.add(new AudioRange(1200));
               timeline = npc.get(Timeline);
               if(timeline)
               {
                  timeline.labelReached.add(Command.create(playCharacterAudio,npc));
               }
               children = Children(npc.get(Children));
               if(children)
               {
                  blink = children.getChildByName("blink");
                  if(blink)
                  {
                     blinkTimer = new TimedEvent(Math.random() * 10 + 7,0,Command.create(npcBlink,blink));
                     blinkTimers.push(blinkTimer);
                     if(id)
                     {
                        SceneUtil.addTimedEvent(this,blinkTimer,id.id + "blink");
                     }
                  }
               }
            }
            npcNode = npcNode.next;
         }
      }
      
      private function npcBlink(blink:Entity) : void
      {
         var timeline:Timeline = blink.get(Timeline);
         if(timeline)
         {
            timeline.gotoAndPlay("blink");
         }
      }
      
      private function playCharacterAudio(label:String, character:Entity) : void
      {
         var path:String = null;
         var audio:Audio = character.get(Audio);
         var hitAudio:HitAudio = character.get(HitAudio);
         if(label.indexOf("step") > -1 && label.indexOf("step") < 1)
         {
            if(hitAudio)
            {
               hitAudio.active = true;
               hitAudio.action = "step";
            }
         }
         else if(label.indexOf("impact") > -1 && label.indexOf("impact") < 1)
         {
            if(hitAudio)
            {
               hitAudio.active = true;
               hitAudio.action = "impact";
            }
         }
         else if(label.indexOf("clink") > -1 && label.indexOf("clink") < 1)
         {
            path = "metal_ball_tap_06.mp3";
         }
         else if(label.indexOf("clip") > -1 && label.indexOf("clip") < 1)
         {
            path = "coin_02.mp3";
         }
         else if(label.indexOf("drop") > -1 && label.indexOf("drop") < 1)
         {
            if(hitAudio)
            {
               hitAudio.active = true;
               hitAudio.action = "impact";
            }
         }
         else if(label.indexOf("drop_box") > -1 && label.indexOf("drop_box") < 1)
         {
            path = "falling_01.mp3";
         }
         else if(label.indexOf("eat") > -1 && label.indexOf("eat") < 1)
         {
            path = "chewing_2a.mp3";
         }
         else if(label.indexOf("grab") > -1 && label.indexOf("grab") < 1)
         {
            path = "metal_impact_05.mp3";
         }
         else if(label.indexOf("hinge") > -1 && label.indexOf("hinge") < 1)
         {
            path = "creaky_metal_03.mp3";
         }
         else if(label.indexOf("hit") > -1 && label.indexOf("hit") < 1)
         {
            path = "whack_01.mp3";
         }
         else if(label.indexOf("knock") > -1 && label.indexOf("knock") < 1)
         {
            path = "ls_glass_01.mp3";
         }
         else if(label.indexOf("pant") > -1 && label.indexOf("pant") < 1)
         {
            path = "lion_roar_01.mp3";
         }
         else if(label.indexOf("pedal") > -1 && label.indexOf("pedal") < 1)
         {
            path = "metal_chains_02.mp3";
         }
         else if(label.indexOf("sing") > -1 && label.indexOf("sing") < 1)
         {
            path = "retro_chatter_04.mp3";
         }
         else if(label.indexOf("slap") > -1 && label.indexOf("slap") < 1)
         {
            path = "npc_click_01.mp3";
         }
         else if(label.indexOf("struggle") > -1 && label.indexOf("struggle") < 1)
         {
            path = "rubber_stretch_14.mp3";
         }
         if(path)
         {
            audio.play("effects/" + path,false,"position");
         }
      }
      
      protected function showDetectivePage(pageNumber:int, handler:Function = null) : void
      {
         var popup:DetectiveLogPopup = addChildGroup(new DetectiveLogPopup()) as DetectiveLogPopup;
         popup.id = "detectivePopup";
         var paramList:ParamList = new ParamList();
         paramList.addParam("totalPages",9);
         paramList.addParam("pageEvent","got_detective_log_page_");
         paramList.addParam("bookEvent","gotItem_detective_log");
         paramList.addParam("screenAsset","detective_log.swf");
         paramList.addParam("groupPrefix","scenes/timmy/shared/popups/");
         paramList.addParam("flipPages",true);
         popup.setParams(paramList);
         popup.closeClicked.addOnce(Command.create(relockScene,handler));
         popup.init(overlayContainer);
         popup.ready.addOnce(Command.create(popup.openToPage,pageNumber));
      }
      
      private function relockScene(popup:DetectiveLogPopup, handler:Function) : void
      {
         if(Boolean(handler))
         {
            handler();
         }
      }
      
      protected function callTotalOver(... p) : void
      {
         CharUtils.faceTargetEntity(player,_total);
         CharUtils.setAnim(player,WaveFront);
         var sleep:Sleep = _total.get(Sleep);
         sleep.sleeping = false;
         sleep.ignoreOffscreenSleep = true;
         Display(_total.get(Display)).visible = true;
         var playerSpatial:Spatial = player.get(Spatial);
         var totalSpatial:Spatial = _total.get(Spatial);
         CharUtils.moveToTarget(_total,playerSpatial.x,totalSpatial.y,false,totalReached,new Point(180,100));
      }
      
      private function totalReached(... p) : void
      {
         shellApi.completeEvent("total_following");
         CharUtils.triggerSpecialAbility(player);
      }
      
      private function checkForAssembledParts(event:String) : void
      {
         if(shellApi.checkEvent("got_detective_log_page_2") && !shellApi.checkEvent("got_all_lazybear_parts"))
         {
            if(event == "hasItem_" + "box" && shellApi.checkHasItem("permanent_marker") && shellApi.checkHasItem("camera"))
            {
               lazybearReady();
            }
            else if(event == "hasItem_" + "permanent_marker" && shellApi.checkHasItem("camera") && shellApi.checkHasItem("box"))
            {
               lazybearReady();
            }
            else if(event == "hasItem_" + "camera" && shellApi.checkHasItem("box") && shellApi.checkHasItem("permanent_marker"))
            {
               lazybearReady();
            }
         }
         if(shellApi.checkEvent("got_detective_log_page_9") && !shellApi.checkEvent("got_all_totalmobile_parts"))
         {
            if(event == "hasItem_" + "wagon" && shellApi.checkHasItem("bucket") && shellApi.checkHasItem("chicken_nuggets") && shellApi.checkHasItem("rope"))
            {
               totalMobileReady();
            }
            else if(event == "hasItem_" + "bucket" && shellApi.checkHasItem("chicken_nuggets") && shellApi.checkHasItem("rope") && shellApi.checkHasItem("wagon"))
            {
               totalMobileReady();
            }
            else if(event == "hasItem_" + "chicken_nuggets" && shellApi.checkHasItem("rope") && shellApi.checkHasItem("wagon") && shellApi.checkHasItem("bucket"))
            {
               totalMobileReady();
            }
            else if(event == "hasItem_" + "rope" && shellApi.checkHasItem("wagon") && shellApi.checkHasItem("bucket") && shellApi.checkHasItem("chicken_nuggets"))
            {
               totalMobileReady();
            }
            else if(event == "got_detective_log_page_9" && shellApi.checkHasItem("bucket") && shellApi.checkHasItem("chicken_nuggets") && shellApi.checkHasItem("rope") && shellApi.checkHasItem("wagon"))
            {
               totalMobileReady();
            }
         }
      }
      
      private function lazybearReady() : void
      {
         EntityUtils.removeAllWordBalloons(this);
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("got_lazybear");
         shellApi.completeEvent("got_all_lazybear_parts");
      }
      
      private function totalMobileReady() : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("got_totalmobile");
         shellApi.completeEvent("got_all_totalmobile_parts");
      }
      
      protected function totalUnfollow() : void
      {
         CharUtils.stopFollowEntity(_total);
         shellApi.removeEvent("total_following");
      }
      
      protected function totalFollow() : void
      {
         this.shellApi.completeEvent("total_present");
         var display:Display = _total.get(Display);
         display.visible = true;
         CharUtils.stateDrivenOn(_total);
         CharUtils.followEntity(_total,player,new Point(240,100));
         shellApi.completeEvent("total_following");
      }
      
      protected function setHideTotal(hide:Boolean) : void
      {
         var sleep:Sleep = _total.get(Sleep);
         if(!sleep)
         {
            sleep = new Sleep();
            _total.add(sleep);
         }
         sleep.sleeping = hide;
         sleep.ignoreOffscreenSleep = true;
         Display(_total.get(Display)).visible = !hide;
      }
      
      protected function positionTotal(isOnLeft:Boolean, handler:Function = null) : void
      {
         var targetX:Number = NaN;
         if(shellApi.checkEvent("total_following"))
         {
            targetX = isOnLeft ? -200 : 200;
            CharUtils.moveToTarget(_total,Spatial(player.get(Spatial)).x + targetX,Spatial(_total.get(Spatial)).y,true,Command.create(totalFacePlayer,isOnLeft,handler),new Point(50,100));
         }
         else if(Boolean(handler))
         {
            handler();
         }
      }
      
      private function totalFacePlayer(total:Entity, isOnLeft:Boolean, handler:Function = null) : void
      {
         CharUtils.setDirection(_total,isOnLeft);
         CharUtils.followEntity(_total,player,new Point(200,100));
         if(Boolean(handler))
         {
            handler();
         }
      }
      
      protected function totalDance() : void
      {
         var npcNode:NpcNode = null;
         var npcEntity:Entity = null;
         var character:Character = null;
         Timeline(_total.get(Timeline)).gotoAndPlay("dance");
         _totalDistraction = true;
         var npcNodes:NodeList = systemManager.getNodeList(NpcNode);
         npcNode = npcNodes.head;
         while(npcNode)
         {
            npcEntity = npcNode.entity;
            if(!npcEntity.sleeping)
            {
               if(npcEntity != _total)
               {
                  character = npcEntity.get(Character);
                  if(character.variant == "movieclip")
                  {
                     CharUtils.stateDrivenOff(npcEntity);
                     Timeline(npcEntity.get(Timeline)).gotoAndPlay("distracted");
                     CharUtils.faceTargetEntity(npcEntity,_total);
                  }
                  else
                  {
                     CharUtils.setAnimSequence(npcEntity,new <Class>[Dizzy,Dizzy],true);
                  }
               }
            }
            npcNode = npcNode.next;
         }
      }
      
      protected function stopDistractedNPCs() : void
      {
         var npcNode:NpcNode = null;
         var npcEntity:Entity = null;
         var character:Character = null;
         _totalDistraction = false;
         var npcNodes:NodeList = systemManager.getNodeList(NpcNode);
         npcNode = npcNodes.head;
         while(npcNode)
         {
            npcEntity = npcNode.entity;
            if(npcEntity != _total)
            {
               character = npcEntity.get(Character);
               if(character.variant == "movieclip")
               {
                  CharUtils.stateDrivenOff(npcEntity);
                  Timeline(npcEntity.get(Timeline)).gotoAndPlay("stand");
               }
               else
               {
                  CharUtils.setAnim(npcEntity,Stand);
               }
            }
            npcNode = npcNode.next;
         }
      }
      
      protected function feedTotalAndThen(handler:Function) : void
      {
         this.totalReset();
         CharUtils.faceTargetEntity(player,_total);
         CharUtils.faceTargetEntity(_total,player);
         var timeline:Timeline = _total.get(Timeline);
         timeline.gotoAndPlay("treat");
         timeline.handleLabel("treat_end",handler);
      }
      
      protected function totalReset() : void
      {
         this.showTrash(true);
         this.toggleTrashBounce(false);
         this.stopDistractedNPCs();
         this.totalUnfollow();
         CharUtils.stateDrivenOff(_total);
         Motion(_total.get(Motion)).zeroMotion("x");
         Sleep(_total.get(Sleep)).sleeping = false;
         var timeline:Timeline = _total.get(Timeline);
         timeline.removeLabelHandler(this.totalDance);
         timeline.removeLabelHandler(this.totalFollow);
      }
      
      private function setupTrash() : void
      {
         var trashDisplay:DisplayObjectContainer = null;
         var bounds:Rectangle = null;
         var flies:SwarmingFlies = null;
         var sceneInteraction:SceneInteraction = null;
         var trash:Entity = this.getEntityById("trashInteraction");
         if(trash)
         {
            trashDisplay = Display(trash.get(Display)).displayObject;
            bounds = trashDisplay.getBounds(trashDisplay);
            flies = new SwarmingFlies();
            flies.init(new Point(0,bounds.top));
            EmitterCreator.create(this,trashDisplay,flies);
            sceneInteraction = trash.get(SceneInteraction);
            sceneInteraction.reached.add(playerReachedTrash);
            _audioGroup.addAudioToEntity(trash);
            trash.add(new AudioRange(600));
            Audio(trash.get(Audio)).playCurrentAction("trigger");
            this.showTrash(true);
            toggleTrashBounce(false);
         }
      }
      
      private function playerReachedTrash(player:Entity, trash:Entity) : void
      {
         var trashBounce:Entity = null;
         var trashSpatial:Spatial = null;
         if(shellApi.checkEvent("total_following"))
         {
            trashBounce = this.getEntityById("trashBounce");
            if(trashBounce)
            {
               this.totalUnfollow();
               trashSpatial = trashBounce.get(Spatial);
               CharUtils.moveToTarget(_total,trashSpatial.x,trashSpatial.y,false,Command.create(totalReachedTrash,trash),new Point(10,100));
            }
         }
         else if(shellApi.checkEvent("unlocked_cabinet"))
         {
            Dialog(player.get(Dialog)).sayById("wheres_total");
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("cant_use_trash");
         }
      }
      
      private function totalReachedTrash(total:Entity, trash:Entity) : void
      {
         var timeline:Timeline = null;
         if(!shellApi.checkEvent("total_following"))
         {
            CharUtils.stateDrivenOff(_total);
            CharUtils.faceTargetEntity(_total,trash);
            timeline = _total.get(Timeline);
            timeline.gotoAndPlay("trash");
            timeline.handleLabel("hide_trash",showTrash);
            timeline.handleLabel("impact",toggleTrashBounce);
         }
      }
      
      protected function showTrash(show:Boolean = false) : void
      {
         var trash:Entity = this.getEntityById("trashInteraction");
         if(trash)
         {
            Display(trash.get(Display)).visible = show;
            if(show)
            {
               ToolTipCreator.addToEntity(trash);
            }
            else
            {
               ToolTipCreator.removeFromEntity(trash);
            }
         }
      }
      
      private function toggleTrashBounce(on:Boolean = true) : void
      {
         var bounce:Bounce = null;
         var trashBounce:Entity = this.getEntityById("trashBounce");
         if(trashBounce)
         {
            if(on)
            {
               trashBounce.add(_trashBounce);
            }
            else
            {
               bounce = trashBounce.remove(Bounce) as Bounce;
               this._trashBounce = bounce ? bounce : this._trashBounce;
            }
         }
      }
      
      protected function makeEntity(asset:MovieClip, sequence:BitmapSequence = null, frameLabel:String = null, playing:Boolean = false, quality:Number = NaN) : Entity
      {
         var entity:Entity = null;
         var timeline:Timeline = null;
         var bitmapQuality:Number = quality ? quality : PerformanceUtils.defaultBitmapQuality + 1;
         if(sequence)
         {
            entity = EntityUtils.createSpatialEntity(this,asset);
            entity = BitmapTimelineCreator.convertToBitmapTimeline(entity,asset,true,sequence,bitmapQuality);
            timeline = entity.get(Timeline);
            if(frameLabel)
            {
               if(playing)
               {
                  timeline.gotoAndPlay(frameLabel);
               }
               else
               {
                  timeline.gotoAndStop(frameLabel);
               }
            }
            else
            {
               timeline.gotoAndStop(0);
            }
         }
         else
         {
            if(PerformanceUtils.qualityLevel <= 60)
            {
               super.convertContainer(asset,bitmapQuality);
            }
            entity = EntityUtils.createSpatialEntity(this,asset);
         }
         entity.add(new Id(asset.name)).add(new AudioRange(1200));
         _audioGroup.addAudioToEntity(entity);
         return entity;
      }
      
      protected function makeAutomobile(group:Group, asset:MovieClip, moveToTop:Boolean = true) : Entity
      {
         var vehicle:Entity = null;
         var tire:Entity = null;
         var number:int = 1;
         var tireClip:MovieClip = asset["tire" + number];
         vehicle = EntityUtils.createSpatialEntity(this,asset);
         vehicle.add(new Id(asset.name)).add(new Motion()).add(new AudioRange(1200));
         _audioGroup.addAudioToEntity(vehicle);
         if(moveToTop)
         {
            DisplayUtils.moveToTop(Display(vehicle.get(Display)).displayObject);
         }
         if(asset["pants"])
         {
            super.convertContainer(asset["pants"],PerformanceUtils.defaultBitmapQuality + 1);
         }
         if(PerformanceUtils.qualityLevel <= 60)
         {
            if(asset["front"])
            {
               super.convertContainer(asset["front"],PerformanceUtils.defaultBitmapQuality + 1);
            }
            if(asset["back"])
            {
               super.convertContainer(asset["back"],PerformanceUtils.defaultBitmapQuality + 1);
            }
         }
         do
         {
            if(PerformanceUtils.qualityLevel <= 60)
            {
               super.convertContainer(tireClip,PerformanceUtils.defaultBitmapQuality + 1);
            }
            tire = EntityUtils.createSpatialEntity(this,tireClip);
            tire.add(new Id("tire" + number)).add(new Motion());
            number++;
            tireClip = asset["tire" + number];
            EntityUtils.addParentChild(tire,vehicle);
         }
         while(tireClip);
         return vehicle;
      }
      
      protected function moveVehicle(vehicle:Entity, destinationX:Number, velocity:Number, handler:Function) : void
      {
         var spatial:Spatial = vehicle.get(Spatial);
         rotateWheels(vehicle,velocity);
         var motion:Motion = vehicle.get(Motion);
         motion.velocity.x = velocity;
         var audio:Audio = vehicle.get(Audio);
         audio.playCurrentAction("drive");
         var operator:String = spatial.x > destinationX ? "<=" : ">=";
         var threshold:Threshold = new Threshold("x",operator);
         threshold.threshold = destinationX;
         threshold.entered.addOnce(Command.create(handler,vehicle));
         vehicle.add(threshold);
         if(!getSystem(ThresholdSystem))
         {
            addSystem(new ThresholdSystem());
         }
      }
      
      protected function rotateWheels(vehicle:Entity, rotationVelocity:Number) : void
      {
         var motion:Motion = null;
         var tire:Entity = null;
         var number:int = 1;
         tire = EntityUtils.getChildById(vehicle,"tire" + number);
         do
         {
            motion = tire.get(Motion);
            motion.rotationVelocity = rotationVelocity;
            number++;
         }
         while(tire = EntityUtils.getChildById(vehicle,"tire" + number), tire);
      }
      
      protected function vehicleSmoke(vehicle:Entity, offset:Point = null, accel:Point = null) : void
      {
         var emitter2D:Emitter2D = null;
         var startVelX:Point = null;
         var startVelY:Point = null;
         var accelX:Number = NaN;
         var accelY:Number = NaN;
         var offsetX:Number = NaN;
         var offsetY:Number = NaN;
         if(PerformanceUtils.defaultBitmapQuality >= 50)
         {
            emitter2D = new Emitter2D();
            emitter2D.counter = new Random(20,25);
            emitter2D.addInitializer(new ImageClass(Blob,[17,15658734],true,30));
            emitter2D.addInitializer(new AlphaInit(0.6,0.7));
            emitter2D.addInitializer(new Lifetime(1,2));
            startVelX = accel ? new Point(20,-20) : new Point(-250,-20);
            startVelY = accel ? new Point(100,-40) : new Point(-300,-40);
            emitter2D.addInitializer(new Velocity(new LineZone(startVelX,startVelY)));
            emitter2D.addInitializer(new Position(new EllipseZone(new Point(0,0),4,3)));
            emitter2D.addAction(new Age(Quartic.easeInOut));
            emitter2D.addAction(new Move());
            emitter2D.addAction(new RandomDrift(100,100));
            emitter2D.addAction(new ScaleImage(0.7,1.5));
            emitter2D.addAction(new Fade(0.8,0.1));
            accelX = accel ? accel.x : 50;
            accelY = accel ? accel.y : -120;
            emitter2D.addAction(new Accelerate(accelX,accelY));
            offsetX = offset ? offset.x : 0;
            offsetY = offset ? offset.y : 0;
            EmitterCreator.create(this,_hitContainer,emitter2D,offsetX,offsetY,vehicle,"exhaust",vehicle.get(Spatial));
         }
      }
      
      public function setupStink(group:Group, clipToReplace:MovieClip = null, completeHandler:Function = null) : void
      {
         loadTimelineStink(group,clipToReplace,completeHandler);
      }
      
      private function loadTimelineStink(group:Group, clipToReplace:MovieClip = null, loadHandler:Function = null) : void
      {
         group.shellApi.loadFile(group.shellApi.assetPrefix + "scenes/timmy/shared/stinkTimeline.swf",Command.create(onTimelineStinkLoaded,null,clipToReplace,loadHandler));
      }
      
      private function onTimelineStinkLoaded(clip:MovieClip, entity:Entity = null, clipToReplace:MovieClip = null, loadHandler:Function = null) : void
      {
         if(_stinkSequence == null)
         {
            _stinkSequence = BitmapTimelineCreator.createSequence(clip);
            _stinkTimeline = new Timeline();
            TimelineUtils.parseMovieClip(_stinkTimeline,clip);
            if(entity != null)
            {
               createTimelineStink(entity.group,clipToReplace,entity);
            }
            if(loadHandler != null)
            {
               loadHandler();
            }
         }
      }
      
      protected function createTimelineStink(group:Group, clipToReplace:DisplayObjectContainer = null, entity:Entity = null, addAudio:Boolean = false, target:Entity = null) : Entity
      {
         var timeline:Timeline = null;
         var display:Display = null;
         var bitmapContainer:Bitmap = null;
         var followTarget:FollowTarget = null;
         if(entity == null)
         {
            entity = EntityUtils.createSpatialEntity(group,clipToReplace);
            entity.add(new Id("stink"));
         }
         if(_stinkSequence == null)
         {
            group.shellApi.loadFile(group.shellApi.assetPrefix + "scenes/timmy/shared/stinkTimeline.swf",Command.create(onTimelineStinkLoaded,entity,clipToReplace));
         }
         else
         {
            entity.add(_stinkSequence);
            timeline = _stinkTimeline.duplicate();
            entity.add(timeline);
            entity.add(new TimelineMaster());
            timeline.reset();
            display = entity.get(Display);
            DisplayUtils.removeAllChildren(display.displayObject);
            bitmapContainer = new Bitmap(null,"auto",true);
            display.displayObject.addChild(bitmapContainer);
            display.alpha = clipToReplace.alpha;
            MovieClip(display.displayObject).filters = [];
            entity.add(new BitmapTimeline(bitmapContainer));
         }
         if(addAudio)
         {
            addStinkAudio(group,entity,clipToReplace.scaleX);
         }
         if(target)
         {
            followTarget = new FollowTarget(target.get(Spatial));
            followTarget.offset = new Point(0,Edge(target.get(Edge)).rectangle.top);
            entity.add(followTarget);
            EntityUtils.addParentChild(entity,target);
         }
         return entity;
      }
      
      private function addStinkAudio(group:Group, entity:Entity, scale:Number) : void
      {
         entity.add(new AudioRange(1000 * scale,0.01,1));
         _audioGroup.addAudioToEntity(entity);
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("trigger");
      }
   }
}

