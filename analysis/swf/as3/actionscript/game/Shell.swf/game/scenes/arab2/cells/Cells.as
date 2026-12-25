package game.scenes.arab2.cells
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.RectangularCollider;
   import game.components.entity.collider.SceneObjectCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.Item;
   import game.components.hit.Platform;
   import game.components.hit.SceneObjectHit;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.motion.Mass;
   import game.components.motion.SceneObjectMotion;
   import game.components.motion.TargetSpatial;
   import game.components.motion.Threshold;
   import game.components.render.DynamicWire;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.motion.SceneObjectCreator;
   import game.creators.scene.HitCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Salute;
   import game.data.animation.entity.character.Sleep;
   import game.data.animation.entity.character.Stomp;
   import game.particles.FlameCreator;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.arab2.Arab2Events;
   import game.scenes.arab2.shared.MagicSandGroup;
   import game.scenes.deepDive2.predatorArea.particles.GlassParticles;
   import game.systems.hit.SceneObjectHitRectSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.render.DynamicWireSystem;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class Cells extends PlatformerGameScene
   {
      
      private var _events:Arab2Events;
      
      private var _sceneObjectCreator:SceneObjectCreator;
      
      private const BREAK_ROOF:String = "effects/stone_break_06.mp3";
      
      private const BREAK_WALL:String = "effects/large_stone_01.mp3";
      
      private const HIT_ROOF:String = "effects/arrow_hit_rock_01.mp3";
      
      private const BREAK_BED:String = "effects/wood_break_01.mp3";
      
      private const GUARD_HIT_SOUND:String = "effects/big_pow_01.mp3";
      
      private const CAUGHT_PLAYER:String = "effects/event_07.mp3";
      
      private const CAUGHT_MUSIC:String = "music/caught_by_thieves.mp3";
      
      private const OPEN_CAGE:String = "effects/door_prison_01.mp3";
      
      private var magicSandGroup:MagicSandGroup;
      
      private var charGroup:CharacterGroup;
      
      private var _flameCreator:FlameCreator;
      
      private var roofHits:int = 0;
      
      private var roofEmitter:GlassParticles;
      
      private var wallEmitter:GlassParticles;
      
      public function Cells()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/arab2/cells/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         charGroup = getGroupById("characterGroup") as CharacterGroup;
         setupMagicSand();
         setupDropObjects();
         setupGuards();
         setupBreakableBarriers();
         setupVizierCage();
         setupKey();
         setupFire();
         super.shellApi.eventTriggered.add(handleEvents);
      }
      
      private function handleEvents(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "player_caught_cells")
         {
            showFail();
         }
         else if(event == "viz_chatted")
         {
            unlock();
            shellApi.completeEvent("talked_to_vizier");
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,moveViz));
         }
         if(!shellApi.checkEvent("vizier_following"))
         {
            if(event == "open_cell")
            {
               unlockCage();
            }
            else if(event == "use_cell_key")
            {
               moveToCage();
            }
         }
      }
      
      private function moveToCage() : void
      {
         var path:Vector.<Point> = new Vector.<Point>();
         path.push(new Point(_hitContainer["nav0"].x,_hitContainer["nav0"].y));
         path.push(new Point(_hitContainer["nav1"].x,_hitContainer["nav1"].y));
         CharUtils.followPath(player,path,delayOpen,false,false,new Point(20,100),true);
      }
      
      private function delayOpen(... p) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(0.4,1,unlockCage));
      }
      
      private function setupVizierCage() : void
      {
         var vizier:Entity = getEntityById("vizier");
         SceneInteraction(vizier.get(SceneInteraction)).ignorePlatformTarget = false;
         if(!shellApi.checkEvent("talked_to_vizier"))
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,talkToVizier));
         }
         else if(!shellApi.checkEvent("vizier_following"))
         {
            EntityUtils.position(vizier,1185,1455);
         }
         else if(!this.shellApi.checkItemEvent("medal_arabian2"))
         {
            EntityUtils.position(vizier,player.get(Spatial).x + 30,player.get(Spatial).y);
            CharUtils.followEntity(vizier,player,new Point(150,100));
         }
         else
         {
            this.removeEntity(vizier);
         }
         var clip:MovieClip = _hitContainer["gate"];
         var cage:Entity = TimelineUtils.convertClip(clip,this,null,null,false);
         if(PlatformUtils.isMobileOS)
         {
            BitmapTimelineCreator.convertToBitmapTimeline(cage,clip);
         }
         cage.add(new Id("gate"));
         if(shellApi.checkEvent("vizier_following"))
         {
            Timeline(cage.get(Timeline)).gotoAndStop("opened");
            removeEntity(getEntityById("cellWall"));
         }
         else
         {
            Timeline(cage.get(Timeline)).gotoAndStop("closed");
         }
      }
      
      private function unlockCage(... p) : void
      {
         CharUtils.setDirection(player,false);
         var cage:Entity = getEntityById("gate");
         removeEntity(getEntityById("cellWall"));
         CharUtils.setAnim(player,Salute);
         Timeline(player.get(Timeline)).handleLabel("stop",Command.create(Timeline(cage.get(Timeline)).gotoAndPlay,"open"));
         Timeline(player.get(Timeline)).handleLabel("stop",Command.create(AudioUtils.play,this,"effects/door_prison_01.mp3",2));
         var vizier:Entity = getEntityById("vizier");
         Timeline(cage.get(Timeline)).handleLabel("opened",Command.create(vizFreed,vizier));
         CharUtils.followEntity(vizier,player,new Point(150,100));
         shellApi.triggerEvent("vizier_following",true);
      }
      
      private function vizFreed(vizier:Entity) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,Command.create(Dialog(vizier.get(Dialog)).sayById,"out")));
      }
      
      private function moveViz(... p) : void
      {
         var vizier:Entity = getEntityById("vizier");
         CharUtils.moveToTarget(vizier,1185,1465);
      }
      
      private function talkToVizier() : void
      {
         var vizier:Entity = getEntityById("vizier");
         var dialog:Dialog = Dialog(vizier.get(Dialog));
         dialog.sayById("start");
         SceneUtil.setCameraTarget(this,vizier);
         SceneUtil.lockInput(this,true);
      }
      
      private function unlock(... p) : void
      {
         SceneUtil.setCameraTarget(this,player);
         SceneUtil.lockInput(this,false);
      }
      
      private function setupBreakableBarriers() : void
      {
         var zone:Zone = null;
         var chain:Entity = null;
         var follow:FollowTarget = null;
         var roofEmitEnt:Entity = null;
         var wallEmitEnt:Entity = null;
         var bed:Entity = null;
         var ballPlat:Entity = null;
         addSystem(new DynamicWireSystem(),2);
         var ball:Entity = getEntityById("dropper0");
         var roof:Entity = EntityUtils.createMovingTimelineEntity(this,_hitContainer["breakableRoofArt"],_hitContainer,false);
         var wall:Entity = EntityUtils.createMovingTimelineEntity(this,_hitContainer["breakableRockArt"],_hitContainer,false);
         if(!shellApi.checkEvent("player_escaped_cells"))
         {
            zone = new Zone();
            zone.shapeHit = true;
            zone.pointHit = false;
            zone.entered.add(Command.create(hitRoof,roof));
            roof.add(zone);
            wall.add(new Id("bWall"));
            chain = EntityUtils.createSpatialEntity(this,_hitContainer["chain"]);
            chain.add(new Id("chain"));
            chain.add(new TargetSpatial(wall.get(Spatial)));
            chain.add(new DynamicWire(300,8947848,3355443,2,1));
            follow = new FollowTarget(ball.get(Spatial),1,false,true);
            follow.offset = new Point(0,-40);
            chain.add(follow);
            roofEmitter = new GlassParticles();
            roofEmitter.init(BitmapUtils.createBitmapData(_hitContainer["shard1"]),170,250,0,500);
            roofEmitEnt = EmitterCreator.create(this,_hitContainer,roofEmitter,0,0,roof,null,roof.get(Spatial));
            wallEmitter = new GlassParticles();
            wallEmitter.init(BitmapUtils.createBitmapData(_hitContainer["shard2"]),-170,300,-170,600);
            wallEmitEnt = EmitterCreator.create(this,_hitContainer,wallEmitter,0,0,wall,null,wall.get(Spatial));
            wallEmitEnt.get(Spatial).rotation = -90;
         }
         else
         {
            Timeline(roof.get(Timeline)).gotoAndStop("broken");
            Timeline(wall.get(Timeline)).gotoAndStop("end");
            removeEntity(getEntityById("breakableWall"));
            removeEntity(getEntityById("breakableRoof"));
            bed = getEntityById("bed");
            bed.get(Spatial).x = 670;
            Timeline(bed.get(Timeline)).gotoAndStop("broken");
            ballPlat = getEntityById("ballPlatform");
            Display(ballPlat.get(Display)).isStatic = false;
            follow = new FollowTarget(ball.get(Spatial),1);
            follow.offset = new Point(0,-20);
            ballPlat.add(follow);
            bed.remove(Platform);
            bed.remove(SceneObjectHit);
            ball.remove(SceneObjectHit);
            ball.remove(Threshold);
            EntityUtils.positionByEntity(ball,bed,false,false);
            ball.get(Spatial).rotation = 90;
         }
      }
      
      private function hitRoof(z:String, c:String, roofArt:Entity) : void
      {
         var roof:Entity = null;
         if(c == "player")
         {
            if(roofHits < 2)
            {
               roofHits++;
               AudioUtils.play(this,"effects/arrow_hit_rock_01.mp3",1,false);
               roofArt.get(Timeline).gotoAndStop(roofHits);
            }
            else
            {
               AudioUtils.play(this,"effects/stone_break_06.mp3",1.4,false);
               roofArt.get(Timeline).gotoAndStop("broken");
               roof = getEntityById("breakableRoof");
               removeEntity(roof);
               roofArt.remove(Zone);
               explodeRoof(roofArt);
            }
         }
      }
      
      private function explodeRoof(roof:Entity) : void
      {
         roofEmitter.spark(60);
      }
      
      private function setupMagicSand() : void
      {
         magicSandGroup = getGroupById("MagicSandGroup") as MagicSandGroup;
         if(!magicSandGroup)
         {
            magicSandGroup = MagicSandGroup(this.addChildGroup(new MagicSandGroup(_hitContainer)));
         }
         magicSandGroup.setupPlatforms();
      }
      
      private function setupDropObjects() : void
      {
         var g:int = 0;
         var guard:Entity = null;
         var ball:Entity = null;
         var clip:MovieClip = null;
         var bounds:Rectangle = null;
         var zone:Zone = null;
         var zoneEnt:Entity = null;
         var i:int = 0;
         var audioGroup:AudioGroup = null;
         _sceneObjectCreator = new SceneObjectCreator();
         super.addSystem(new SceneObjectHitRectSystem());
         player.add(new SceneObjectCollider());
         player.add(new RectangularCollider());
         player.add(new Mass(100));
         for(g = 0; g < 3; )
         {
            guard = getEntityById("guard" + g);
            if(guard)
            {
               SceneInteraction(guard.get(SceneInteraction)).ignorePlatformTarget = false;
            }
            g++;
         }
         for(i = 0; _hitContainer["dropper" + i] != null; )
         {
            clip = _hitContainer["bounds" + i];
            bounds = new Rectangle(clip.x,clip.y,clip.width,clip.height);
            _hitContainer.removeChild(clip);
            clip = _hitContainer["dropper" + i];
            if(PlatformUtils.isMobileOS)
            {
               convertContainer(clip);
            }
            ball = _sceneObjectCreator.createCircle(clip,0.01,super.hitContainer,clip.x,clip.y,null,null,bounds,this,null,null,400);
            SceneObjectMotion(ball.get(SceneObjectMotion)).rotateByPlatform = false;
            if(i != 0)
            {
               ball.remove(SceneObjectHit);
            }
            ball.add(new Id("dropper" + i));
            ball.add(new WallCollider());
            ball.add(new PlatformCollider());
            ball.add(new ZoneCollider());
            audioGroup = AudioGroup(getGroupById("audioGroup"));
            audioGroup.addAudioToEntity(ball,"dropper" + i);
            new HitCreator().addHitSoundsToEntity(ball,audioGroup.audioData,shellApi,"dropper" + i);
            zoneEnt = getEntityById("zone" + i);
            zone = zoneEnt.get(Zone);
            if(i == 0)
            {
               setupBed();
               ball = getEntityById("bed");
               audioGroup.addAudioToEntity(ball,"bed");
               new HitCreator().addHitSoundsToEntity(ball,audioGroup.audioData,shellApi,"bed");
            }
            zone.entered.add(Command.create(enteredDropZone,ball,zoneEnt));
            i++;
         }
      }
      
      private function setupGuards() : void
      {
         var guardsEvent:* = null;
         var guard:Entity = null;
         if(shellApi.checkEvent("cell_guard_1_down"))
         {
            guard = getEntityById("guard0");
            knockOut(guard);
            removeEntity(getEntityById("zone0"));
         }
         if(shellApi.checkEvent("cell_guard_2_down"))
         {
            guard = getEntityById("guard2");
            knockOut(guard);
            removeEntity(getEntityById("zone2"));
         }
         if(shellApi.checkEvent("cell_jailer_down"))
         {
            guard = getEntityById("guard1");
            if(this.shellApi.checkItemEvent("medal_arabian2"))
            {
               this.removeEntity(guard);
            }
            else
            {
               knockOut(guard);
            }
            removeEntity(getEntityById("zone1"));
         }
      }
      
      private function knockOut(guard:Entity, makeSound:Boolean = false) : void
      {
         CharUtils.setAnim(guard,Sleep);
         SkinUtils.setSkinPart(guard,"eyes","hypnotized");
         guard.get(SceneInteraction).reached.removeAll();
         guard.get(SceneInteraction).reached.add(outCold);
         if(makeSound)
         {
            AudioUtils.play(this,"effects/big_pow_01.mp3",1,false,null,null,1.5);
         }
      }
      
      private function enteredDropZone(zoneId:String, hitId:String, dropper:Entity, zoneEnt:Entity) : void
      {
         var target:Entity = getEntityById("guard" + zoneId.substr(zoneId.length - 1));
         if(hitId == "player")
         {
            catchPlayer(target,zoneEnt);
         }
         else if(hitId.substr(0,hitId.length - 1) == "dropper" || hitId == "bed")
         {
            hitGuard(target,zoneEnt,dropper);
         }
      }
      
      private function smashBed(... p) : void
      {
         var chain:Entity = getEntityById("chain");
         removeEntity(chain);
         var ball:Entity = getEntityById("dropper0");
         var ballPlat:Entity = getEntityById("ballPlatform");
         Display(ballPlat.get(Display)).isStatic = false;
         EntityUtils.positionByEntity(ballPlat,ball,false,false);
         var follow:FollowTarget = new FollowTarget(ball.get(Spatial),1);
         follow.offset = new Point(0,-20);
         ballPlat.add(follow);
         var bed:Entity = getEntityById("bed");
         bed.remove(Platform);
         bed.remove(SceneObjectHit);
         ball.remove(SceneObjectHit);
         ball.get(Spatial).rotation = 90;
         Timeline(bed.get(Timeline)).gotoAndStop("broken");
         AudioUtils.play(this,"effects/large_stone_01.mp3",1,false,null,null,1);
         AudioUtils.play(this,"effects/wood_break_01.mp3",1,false,null,null,1);
         removeWall();
      }
      
      private function removeWall() : void
      {
         var wall:Entity = getEntityById("breakableWall");
         removeEntity(wall);
         var wallArt:Entity = getEntityById("bWall");
         Timeline(wallArt.get(Timeline)).gotoAndPlay("smash");
         shellApi.completeEvent("player_escaped_cells");
         wallEmitter.spark(60);
      }
      
      private function setupBed() : void
      {
         addSystem(new ThresholdSystem());
         var clip:MovieClip = _hitContainer["bedBounds"];
         var bounds:Rectangle = new Rectangle(clip.x,clip.y,clip.width,clip.height);
         _hitContainer.removeChild(clip);
         if(PlatformUtils.isMobileOS)
         {
            convertContainer(clip);
         }
         clip = _hitContainer["bed"];
         var bed:Entity = _sceneObjectCreator.createBox(clip,0.01,super.hitContainer,clip.x,clip.y,null,null,bounds,this,null,null,600);
         bed = TimelineUtils.convertClip(clip,this,bed,null,false);
         SceneObjectMotion(bed.get(SceneObjectMotion)).rotateByPlatform = false;
         bed.add(new Id("bed"));
         bed.add(new WallCollider());
         bed.add(new PlatformCollider());
         bed.add(new ZoneCollider());
         var threshHold:Threshold = new Threshold("y",">");
         threshHold.threshold = 1350;
         threshHold.entered.addOnce(smashBed);
         var ball:Entity = getEntityById("dropper0");
         ball.add(threshHold);
      }
      
      private function hitGuard(guard:Entity, zoneEnt:Entity, dropper:Entity) : void
      {
         knockOut(guard,true);
         removeEntity(zoneEnt);
         var guardId:String = guard.get(Id).id;
         var dropMotion:Motion = dropper.get(Motion);
         dropMotion.velocity.y = -300;
         if(dropper.get(Id).id == "bed")
         {
            removeEntity(getEntityById("ballPlatform"));
         }
         if(guardId == "guard0")
         {
            shellApi.completeEvent("cell_guard_1_down");
         }
         else if(guardId == "guard1")
         {
            dropKey(guard);
         }
         else if(guardId == "guard2")
         {
            shellApi.completeEvent("cell_guard_2_down");
         }
      }
      
      private function outCold(... p) : void
      {
         player.get(Dialog).sayById("outCold");
      }
      
      private function setupKey() : void
      {
         addSystem(new ThresholdSystem());
         var key:Entity = getEntityById("cell_key");
         if(key)
         {
            if(!shellApi.checkEvent("cell_jailer_down"))
            {
               key.get(Display).alpha = 0;
               key.remove(Item);
               ToolTipCreator.removeFromEntity(key);
            }
         }
      }
      
      private function dropKey(guard:Entity) : void
      {
         var p:Point = null;
         var motion:Motion = null;
         var threshold:Threshold = null;
         shellApi.completeEvent("cell_jailer_down");
         var key:Entity = getEntityById("cell_key");
         if(key)
         {
            key.get(Display).alpha = 1;
            ToolTipCreator.addToEntity(key);
            p = EntityUtils.getPosition(key);
            EntityUtils.positionByEntity(key,guard);
            charGroup.addColliders(key);
            motion = new Motion();
            motion.velocity = new Point(100,-400);
            motion.acceleration = new Point(0,700);
            motion.friction = new Point(0.4,0);
            key.add(motion);
            threshold = new Threshold("y",">");
            threshold.threshold = p.y + 5;
            threshold.entered.addOnce(Command.create(landKey,key));
            key.add(threshold);
         }
      }
      
      private function landKey(key:Entity) : void
      {
         key.remove(Motion);
         key.add(new Item());
         SceneUtil.setCameraTarget(this,key);
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,saySomething));
      }
      
      private function saySomething() : void
      {
         unlock();
         Dialog(player.get(Dialog)).sayById("heyKey");
      }
      
      private function catchPlayer(guard:Entity, zoneEnt:Entity) : void
      {
         var dialog:Dialog = Dialog(guard.get(Dialog));
         if(!checkDisguise())
         {
            CharUtils.setAnim(guard,Stomp);
            Timeline(guard.get(Timeline)).handleLabel("end",Command.create(sayHalt,dialog));
            SceneUtil.setCameraTarget(this,guard);
            SceneUtil.lockInput(this,true);
            AudioUtils.play(this,"effects/event_07.mp3",1,false,null,null,1);
         }
      }
      
      private function checkDisguise() : Boolean
      {
         var wearingThiefOutfit:Boolean = true;
         if(!SkinUtils.hasSkinValue(player,"facial","an2_player"))
         {
            wearingThiefOutfit = false;
         }
         if(!SkinUtils.hasSkinValue(player,"overshirt","an2_player"))
         {
            wearingThiefOutfit = false;
         }
         if(wearingThiefOutfit)
         {
            if(!shellApi.checkEvent("player_disguised"))
            {
               shellApi.triggerEvent("player_disguised",true);
            }
         }
         else
         {
            shellApi.removeEvent("player_disguised");
         }
         return wearingThiefOutfit;
      }
      
      private function sayHalt(dialog:Dialog) : void
      {
         dialog.sayById("halt");
      }
      
      private function showFail(... p) : void
      {
         AudioUtils.play(this,"music/caught_by_thieves.mp3",1,false,["effects"]);
         shellApi.loadScene(Cells,NaN,NaN,null,2.5,3.8);
      }
      
      private function setupFire() : void
      {
         _flameCreator = new FlameCreator();
         _flameCreator.setup(this,_hitContainer["fire0"],null,onFlameLoaded);
      }
      
      private function onFlameLoaded() : void
      {
         var clip:MovieClip = null;
         var flame:Entity = null;
         var i:uint = 0;
         for(i = 0; _hitContainer["fire" + i] != null; )
         {
            clip = _hitContainer["fire" + i];
            flame = _flameCreator.createFlame(this,clip,true);
            i++;
         }
      }
   }
}

