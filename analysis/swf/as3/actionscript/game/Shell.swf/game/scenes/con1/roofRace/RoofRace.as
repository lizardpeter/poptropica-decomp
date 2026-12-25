package game.scenes.con1.roofRace
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.components.Emitter;
   import game.components.entity.Dialog;
   import game.components.entity.OriginPoint;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.Zone;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.specialAbility.SpecialAbilityControl;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ItemGroup;
   import game.scenes.con1.center.Center;
   import game.scenes.con1.roofRace.NavigationSmart.SmartNavUtils;
   import game.scenes.con1.roofRace.Timer.Timer;
   import game.scenes.con1.roofRace.Timer.TimerSystem;
   import game.scenes.con1.shared.Poptropicon1Scene;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeck;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeckSystem;
   import game.scenes.survival1.cave.particles.CaveDrip;
   import game.scenes.survival1.cave.particles.CaveSplash;
   import game.systems.entity.character.states.ClimbState;
   import game.systems.entity.character.states.FallState;
   import game.systems.entity.character.states.LandState;
   import game.systems.entity.character.states.RunState;
   import game.systems.entity.character.states.WalkState;
   import game.systems.entity.character.states.touch.JumpState;
   import game.systems.entity.character.states.touch.SkidState;
   import game.systems.entity.character.states.touch.StandState;
   import game.ui.elements.DialogPicturePopup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   
   public class RoofRace extends Poptropicon1Scene
   {
      
      private var path:Vector.<Point>;
      
      private var npc:Entity;
      
      private var finish:Entity;
      
      private var timer:Timer;
      
      private var playerFinished:Boolean = false;
      
      private var npcFinished:Boolean = false;
      
      private var finishLine:Zone;
      
      public function RoofRace()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con1/roofRace/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addSystem(new HitTheDeckSystem());
         setUpNpc();
         setUpFinishLine();
         if(!PlatformUtils.isMobileOS)
         {
            setUpFlies();
            setUpDrips();
         }
         setUpMice();
         setUpAnimations();
      }
      
      private function setUpAnimations() : void
      {
         setUpTimeline(_hitContainer["steam"],24);
         var range:AudioRange = new AudioRange(1500,0,2,Quad.easeOut);
         var flag:Entity = setUpTimeline(_hitContainer["flag"],32);
         if(flag != null)
         {
            flag.add(new Audio()).add(range);
            Audio(flag.get(Audio)).play("effects/flag_flapping_01.mp3",true,"position");
         }
      }
      
      private function setUpTimeline(clip:MovieClip, frameRate:int) : Entity
      {
         if(PlatformUtils.isMobileOS)
         {
            _hitContainer.removeChild(clip);
            return null;
         }
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         TimelineUtils.convertClip(clip,this,entity,null,true,frameRate);
         return entity;
      }
      
      private function setUpMice() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var mouse:Entity = null;
         var look:HitTheDeck = null;
         for(i = 1; i <= 2; )
         {
            clip = _hitContainer["mouse" + i];
            BitmapUtils.convertContainer(clip);
            mouse = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            TimelineUtils.convertClip(clip,this,mouse,null,false);
            Timeline(mouse.get(Timeline)).handleLabel("ending",Command.create(hideMouse,mouse));
            look = new HitTheDeck(player.get(Spatial),200,false);
            look.duck.add(lookAtPlayer);
            mouse.add(look);
            i++;
         }
      }
      
      private function lookAtPlayer(mouse:Entity) : void
      {
         Timeline(mouse.get(Timeline)).play();
         AudioUtils.play(this,"effects/rodent_small_03.mp3",2);
      }
      
      private function hideMouse(mouse:Entity) : void
      {
         var time:Timeline = mouse.get(Timeline);
         time.gotoAndStop(time.currentIndex);
      }
      
      private function setUpTimer() : void
      {
         loadFile("hud.swf",hudLoaded);
      }
      
      private function hudLoaded(hud:MovieClip) : void
      {
         var tf:TextField = hud.tf;
         tf.text = "00:00:00";
         var entity:Entity = EntityUtils.createSpatialEntity(this,hud,overlayContainer);
         Display(entity.get(Display)).moveToBack();
         timer = new Timer(tf,"timer",1,false);
         entity.add(timer);
         addSystem(new TimerSystem());
      }
      
      private function setUpDrips() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var zone:Rectangle = null;
         var rate:Number = NaN;
         var particle:CaveDrip = null;
         var entity:Entity = null;
         var splash:CaveSplash = null;
         var spatial:Spatial = null;
         var range:AudioRange = new AudioRange(1000,0,1,Quad.easeIn);
         for(i = 1; i <= 7; )
         {
            clip = _hitContainer["drips" + i];
            zone = clip.getBounds(_hitContainer);
            rate = Math.random() * 0.1 + 0.1;
            particle = new CaveDrip(zone,rate,i);
            particle.deadParticle.add(playDripAudio);
            entity = EmitterCreator.create(this,_hitContainer,particle,zone.x,zone.y,null,"drip" + i);
            splash = new CaveSplash(new Point(zone.x,zone.bottom));
            entity = EmitterCreator.create(this,this._hitContainer,splash,0,0,null,"splash" + i,null,false);
            entity.add(new Audio()).add(range);
            spatial = entity.get(Spatial);
            spatial.x = zone.x;
            spatial.y = zone.bottom;
            _hitContainer.removeChild(clip);
            i++;
         }
      }
      
      private function playDripAudio(caveDrip:CaveDrip) : void
      {
         var entity:Entity = this.getEntityById("splash" + caveDrip.index);
         var emitter:Emitter = entity.get(Emitter);
         emitter.start = true;
         emitter.emitter.start();
         Audio(entity.get(Audio)).play("effects/drip_0" + Utils.randInRange(1,3) + ".mp3",false,"position");
      }
      
      private function setUpFlies() : void
      {
         var num:int = 0;
         var basePosition:MovieClip = null;
         var i:int = 0;
         var clip:MovieClip = null;
         var fly:Entity = null;
         var flyPos:Spatial = null;
         for(num = 1; num <= 2; )
         {
            basePosition = _hitContainer["fly" + num];
            for(i = 1; i <= 4; )
            {
               clip = new MovieClip();
               clip.graphics.beginFill(0,1);
               clip.graphics.drawCircle(0,0,2);
               clip.graphics.endFill();
               fly = EntityUtils.createSpatialEntity(this,BitmapUtils.createBitmapSprite(clip),_hitContainer);
               flyPos = fly.get(Spatial);
               flyPos.x = basePosition.x + Math.random() * basePosition.width;
               flyPos.y = basePosition.y + Math.random() * basePosition.height;
               fly.add(new SpatialAddition());
               fly.add(new WaveMotion());
               fly.add(new OriginPoint(flyPos.x,flyPos.y));
               fly.add(new Tween());
               moveFly(fly);
               i++;
            }
            _hitContainer.removeChild(basePosition);
            num++;
         }
      }
      
      private function moveFly(fly:Entity) : void
      {
         var wave:WaveMotion = fly.get(WaveMotion);
         wave.data.length = 0;
         wave.data.push(new WaveMotionData("x",Math.random() * 10,Math.random() / 10));
         wave.data.push(new WaveMotionData("y",Math.random() * 10,Math.random() / 10));
         var origin:OriginPoint = fly.get(OriginPoint);
         var targetX:Number = (Math.random() - 0.5) * 250 + origin.x;
         var targetY:Number = (Math.random() - 0.5) * 100 + origin.y;
         var time:Number = Math.random() * 0.25 + 0.5;
         var tween:Tween = fly.get(Tween);
         tween.to(fly.get(Spatial),time,{
            "x":targetX,
            "y":targetY,
            "ease":Linear.easeInOut,
            "onComplete":moveFly,
            "onCompleteParams":[fly]
         });
      }
      
      private function setUpFinishLine() : void
      {
         finish = getEntityById("finishZone");
         finishLine = finish.get(Zone);
         finishLine.entered.add(crossedFinishLine);
         finishLine.pointHit = true;
         finish.remove(Sleep);
      }
      
      private function crossedFinishLine(finishID:String, hitID:String) : void
      {
         var spatial:Spatial = null;
         if(hitID == "player")
         {
            SceneUtil.lockInput(this);
            playerFinished = true;
            if(npcFinished)
            {
               youWin(false);
            }
            else
            {
               spatial = npc.get(Spatial);
               if(spatial.y > 1000)
               {
                  spatial.x = 350;
                  spatial.y = 1000;
                  CharUtils.moveToTarget(npc,405,450);
               }
            }
         }
         else
         {
            npcFinished = true;
            if(playerFinished)
            {
               youWin(true);
            }
         }
         if(timer != null)
         {
            timer.stop();
         }
      }
      
      private function youWin(won:Boolean) : void
      {
         finishLine.entered.removeAll();
         SceneInteraction(npc.get(SceneInteraction)).activated = true;
         var dialog:Dialog = npc.get(Dialog);
         var dialogId:String = "win";
         var version:String = "1";
         if(won)
         {
            dialogId = "loose";
         }
         if(shellApi.checkEvent("won_race"))
         {
            version = "2";
            if(won)
            {
               Dialog(player.get(Dialog)).complete.addOnce(returnToCon);
            }
         }
         else if(won)
         {
            dialog.complete.addOnce(cheetah);
         }
         if(!won)
         {
            dialog.complete.addOnce(createLoosePopup);
         }
         dialog.sayById(dialogId + version);
      }
      
      private function cheetah(... args) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("cheetah");
         dialog.complete.addOnce(dealIsADeal);
      }
      
      private function dealIsADeal(... args) : void
      {
         var dialog:Dialog = npc.get(Dialog);
         dialog.sayById("fine");
         dialog.complete.addOnce(getGem);
      }
      
      private function createLoosePopup(... args) : void
      {
         SceneUtil.lockInput(this,false);
         var loosePopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer,false,true);
         loosePopup.configData("climb_fail.swf",groupPrefix);
         loosePopup.updateText("You lost the race!","Try Again","Quit");
         loosePopup.buttonClicked.add(buttonClicked);
         addChildGroup(loosePopup);
      }
      
      private function buttonClicked(again:Boolean) : void
      {
         if(again)
         {
            shellApi.loadScene(RoofRace);
         }
         else
         {
            returnToCon();
         }
      }
      
      private function returnToCon(... args) : void
      {
         shellApi.removeEvent("skip_preview");
         shellApi.loadScene(Center,300,1500,"left",NaN,2);
      }
      
      private function getGem(... args) : void
      {
         shellApi.completeEvent("won_race");
         if(shellApi.checkHasItem("power_gem"))
         {
            returnToCon();
            return;
         }
         var itemGroup:ItemGroup = super.getGroupById("itemGroup",this) as ItemGroup;
         itemGroup.showAndGetItem("power_gem",null,returnToCon);
      }
      
      private function setUpNpc() : void
      {
         npc = getEntityById("npc");
         npc.add(new ZoneCollider()).add(new SpecialAbilityControl()).remove(Sleep);
         SmartNavUtils.addSmartNavToChar(this,npc);
         var states:Vector.<Class> = new <Class>[ClimbState,FallState,JumpState,LandState,RunState,SkidState,StandState,WalkState];
         CharacterGroup(super.getGroupById("characterGroup")).addFSM(npc,true,states,"stand");
         SceneInteraction(npc.get(SceneInteraction)).reached.removeAll();
         path = SmartNavUtils.createPath(_hitContainer);
         skipIntro(shellApi.checkEvent("skip_preview"));
         getEntityById("climb1").remove(Sleep);
         getEntityById("climb2").remove(Sleep);
      }
      
      private function skipIntro(skip:Boolean) : void
      {
         lockControls();
         if(skip)
         {
            getReady();
         }
         else
         {
            startIntro();
         }
      }
      
      private function startIntro() : void
      {
         Dialog(npc.get(Dialog)).sayById("first");
         shellApi.completeEvent("skip_preview");
      }
      
      override public function handleEventTrigger(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "view_race")
         {
            previewRace();
         }
         if(event == "head_start")
         {
            race();
         }
         if(event == "start_race")
         {
            if(timer != null)
            {
               timer.start();
            }
            returnControls();
         }
         super.handleEventTrigger(event,makeCurrent,init,removeEvent);
      }
      
      private function previewRace() : void
      {
         SceneUtil.setCameraTarget(this,finish,false,0.01);
         SceneUtil.addTimedEvent(this,new TimedEvent(5,1,getReady));
      }
      
      private function getReady() : void
      {
         SceneUtil.setCameraTarget(this,player,false,0.05);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(Dialog(npc.get(Dialog)).sayById,"set")));
      }
      
      private function race(... args) : void
      {
         CharUtils.followPath(npc,path,null,true,false,new Point(50,100),true);
         CharacterMotionControl(npc.get(CharacterMotionControl)).maxVelocityX = 600;
      }
      
      private function lockControls(... args) : void
      {
         SceneUtil.lockInput(this);
      }
      
      private function returnControls(... args) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
      }
   }
}

