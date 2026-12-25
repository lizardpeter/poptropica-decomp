package game.scenes.carrot.processing
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.group.TransportGroup;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.hit.Door;
   import game.components.hit.Platform;
   import game.components.hit.Zone;
   import game.components.motion.RotateControl;
   import game.components.motion.Spring;
   import game.components.motion.TargetSpatial;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.scene.hit.MovingHitData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.scenes.carrot.freezer.Freezer;
   import game.scenes.carrot.processing.components.Dial;
   import game.scenes.carrot.processing.systems.DialSystem;
   import game.scenes.carrot.shared.rabbotEars.RabbotEars;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class Processing extends PlatformerGameScene
   {
      
      private var _events:CarrotEvents;
      
      private var _caught:Boolean;
      
      private var _bunnyCam:Entity;
      
      private var _zap:Entity;
      
      private var _trapDoor:Entity;
      
      private var _trapDoorHit:Entity;
      
      private var _lightRed:MovieClip;
      
      private var _lightGreen:MovieClip;
      
      private var _tornado:Vector.<Entity>;
      
      private var _rotateControl:RotateControl;
      
      private var _transportGroup:TransportGroup;
      
      public function Processing()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/processing/";
         super.init(container);
         _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
         _transportGroup.targetScene = Freezer;
      }
      
      override public function loaded() : void
      {
         var audioGroup:AudioGroup = null;
         var zoneHitEntity:Entity = null;
         var zoneHit:Zone = null;
         var tornadoSeg:Entity = null;
         var wave:WaveMotion = null;
         var i:int = 0;
         super.loaded();
         _events = super.events as CarrotEvents;
         _caught = false;
         super.addSystem(new ThresholdSystem(),2);
         super.addSystem(new WaveMotionSystem());
         var securityPanel:MovieClip = MovieClip(super._hitContainer).securityPanel;
         if(super.shellApi.checkEvent("destroyed_rabbot"))
         {
            super.removeEntity(super.getEntityById("drone2"));
            super.removeEntity(super.getEntityById("drone3"));
         }
         if(!super.shellApi.checkEvent("security_disabled"))
         {
            securityPanel.gotoAndStop(1);
            createBunnyCam(true);
            zoneHitEntity = super.getEntityById("zoneLight");
            zoneHit = zoneHitEntity.get(Zone);
            zoneHit.shapeHit = true;
            zoneHit.entered.add(onZoneEntered);
            audioGroup = super.getGroupById("audioGroup") as AudioGroup;
            audioGroup.addAudioToEntity(zoneHitEntity);
         }
         else
         {
            securityPanel.gotoAndStop(2);
            createBunnyCam(false);
         }
         _lightRed = MovieClip(super._hitContainer).lightRed;
         _lightGreen = MovieClip(super._hitContainer).lightGreen;
         _lightRed.gotoAndStop(1);
         _lightGreen.gotoAndStop(1);
         _trapDoorHit = super.getEntityById("platformTrap");
         _trapDoor = TimelineUtils.convertClip(MovieClip(super._hitContainer).trapDoor,this);
         var doorSecurity:Entity = super.getEntityById("doorSecurity");
         SceneInteraction(doorSecurity.get(SceneInteraction)).reached.removeAll();
         SceneInteraction(doorSecurity.get(SceneInteraction)).reached.add(doorReached);
         _tornado = new Vector.<Entity>();
         for(i = 0; i < 9; )
         {
            wave = new WaveMotion();
            wave.add(new WaveMotionData("x",i * 3,0.05));
            tornadoSeg = EntityUtils.createMovingEntity(this,super._hitContainer["tornado"]["t" + (i + 1)]);
            Spatial(tornadoSeg.get(Spatial)).scaleX = 0;
            tornadoSeg.add(wave);
            tornadoSeg.add(new SpatialAddition());
            _tornado.push(tornadoSeg);
            i++;
         }
         var interactionEnt:Entity = super.getEntityById("interaction");
         var doorTrap:Entity = super.getEntityById("doorTrap");
         var sleep:Sleep = doorTrap.get(Sleep);
         sleep.ignoreOffscreenSleep = true;
         sleep.sleeping = false;
         var dial:Entity = EntityUtils.createSpatialEntity(this,super._hitContainer["interaction"]);
         dial.add(new Dial());
         dial.get(Spatial).rotation = -50;
         interactionEnt.get(SceneInteraction).offsetY = 50;
         var btnClip:MovieClip = MovieClip(EntityUtils.getDisplayObject(dial));
         var dialButton:Entity = ButtonCreator.createButtonEntity(btnClip,this);
         var interaction:Interaction = Interaction(dialButton.get(Interaction));
         var targetSpatial:TargetSpatial = new TargetSpatial(shellApi.inputEntity.get(Spatial));
         dial.add(targetSpatial);
         _rotateControl = new RotateControl();
         _rotateControl.targetInLocal = true;
         this.addSystem(new RotateToTargetSystem());
         interaction.down.add(Command.create(dialTurned,dial));
         interaction.up.add(Command.create(stopDialTurn,dial));
         interaction.out.add(Command.create(stopDialTurn,dial));
         var dialSystem:DialSystem = new DialSystem();
         dialSystem.moved.add(updateVortex);
         super.addSystem(dialSystem);
         audioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(interactionEnt);
         super.addSystem(new ThresholdSystem());
         createBuckets();
         super.shellApi.eventTriggered.add(onEventTriggered);
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "drone_tricked_" + 2)
         {
            Spatial(Entity(super.getEntityById("drone2")).get(Spatial)).scaleX = Spatial(Entity(super.getEntityById("drone2")).get(Spatial)).scaleX * -1;
            SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,Command.create(loadPopup,2)));
         }
         else if(event == "drone_tricked_" + 3)
         {
            Spatial(Entity(super.getEntityById("drone3")).get(Spatial)).scaleX = Spatial(Entity(super.getEntityById("drone3")).get(Spatial)).scaleX * -1;
            SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,Command.create(loadPopup,3)));
         }
      }
      
      private function loadPopup(droneNum:int) : void
      {
         super.addChildGroup(new RabbotEars(super.overlayContainer,new Array("drone_freed_",droneNum)));
      }
      
      private function dialTurned(button:Entity, dial:Entity) : void
      {
         dial.add(_rotateControl);
      }
      
      private function stopDialTurn(button:Entity, dial:Entity) : void
      {
         dial.remove(RotateControl);
         DialSystem(super.getSystem(DialSystem)).ready = true;
      }
      
      private function updateVortex(label:String) : void
      {
         var segment:Entity = null;
         var spatial:Spatial = null;
         var wave:WaveMotion = null;
         var waveData:WaveMotionData = null;
         var step:Number = NaN;
         var i:int = 0;
         for(i = 0; i < _tornado.length; )
         {
            segment = _tornado[i];
            spatial = segment.get(Spatial);
            wave = segment.get(WaveMotion);
            waveData = wave.data[0];
            step = i / 30;
            waveData.magnitude = i * step;
            switch(label)
            {
               case "off":
                  spatial.scaleX = 0;
                  break;
               case "mix":
                  spatial.scaleX = 1 + step;
                  waveData.rate = 0.01 - step;
                  break;
               case "blend":
                  spatial.scaleX = 1.5 + 5 * step;
                  waveData.rate = 0.015 - step;
                  break;
               case "liquify":
                  spatial.scaleX = 2 + 10 * step;
                  waveData.rate = 0.02 - step;
                  break;
               case "vaporize":
                  spatial.scaleX = 3 + 15 * step;
                  waveData.rate = 0.03 - step;
            }
            i++;
         }
         switch(label)
         {
            case "off":
               super.shellApi.triggerEvent("set_off");
               break;
            case "mix":
               super.shellApi.triggerEvent("set_to_mix");
               break;
            case "blend":
               super.shellApi.triggerEvent("set_to_blend");
               break;
            case "liquify":
               super.shellApi.triggerEvent("set_to_liquify");
               break;
            case "vaporize":
               super.shellApi.triggerEvent("set_to_vaporize");
         }
      }
      
      private function onZoneEntered(zoneId:String, characterId:String) : void
      {
         if(zoneId == "zoneLight" && !_caught)
         {
            super.shellApi.triggerEvent("player_surrender");
            _caught = true;
            _transportGroup.transportOut(player);
         }
      }
      
      private function doorReached(entity:Entity, door:Entity) : void
      {
         var trapdoor:Entity = null;
         var display:DisplayObject = null;
         var trapdoorBounds:Rectangle = null;
         var bounds:MotionBounds = null;
         var timeline:Timeline = null;
         if(!super.shellApi.checkEvent("destroyed_rabbot"))
         {
            SceneUtil.lockInput(this);
            trapdoor = this.getEntityById("doorTrap");
            display = Display(trapdoor.get(Display)).displayObject;
            trapdoorBounds = display.getBounds(display.parent);
            bounds = player.get(MotionBounds);
            bounds.box = bounds.box.clone();
            bounds.box.left = trapdoorBounds.left + 20;
            bounds.box.right = trapdoorBounds.right - 20;
            if(SkinUtils.getSkinPart(super.player,"facial").value == "rabbitcon2")
            {
               _lightGreen.gotoAndStop(2);
               Door(door.get(Door)).open = true;
            }
            else
            {
               _lightRed.gotoAndStop(2);
               timeline = _trapDoor.get(Timeline);
               timeline.handleLabel("opened",onOpened,true);
               Timeline(_trapDoor.get(Timeline)).gotoAndPlay("open");
               super.shellApi.triggerEvent("fell_in_trap");
            }
         }
         else
         {
            _lightGreen.gotoAndStop(2);
            Door(door.get(Door)).open = true;
         }
      }
      
      private function onOpened() : void
      {
         _trapDoorHit.remove(Platform);
      }
      
      private function createBuckets() : void
      {
         var bucket:Entity = null;
         var bucketDisplay:Entity = null;
         var axel:Entity = null;
         var displayObject:MovieClip = null;
         var i:int = 0;
         var j:int = 0;
         var numBuckets:int = 2;
         var numCarrots:int = 8;
         for(i = 0; i < numBuckets; )
         {
            bucket = super.getEntityById("bucketHit" + (i + 1));
            bucketDisplay = super.getEntityById("bucket" + (i + 1));
            bucket.remove(MovingHitData);
            bucket.add(new Children());
            displayObject = EntityUtils.getDisplayObject(bucketDisplay) as MovieClip;
            axel = EntityUtils.createMovingEntity(this,displayObject.pully);
            for(j = 0; j < numCarrots; )
            {
               super.loadFile("carrot.swf",onCarrotLoaded,bucket,bucketDisplay);
               j++;
            }
            super.shellApi.triggerEvent("bucket_full_" + (i + 1));
            bucketMove(bucket,bucketDisplay,axel,1);
            i++;
         }
      }
      
      private function bucketReachedMidpoint(bucket:Entity, bucketDisplay:Entity, axel:Entity) : void
      {
         var motion:Motion = bucket.get(Motion);
         var axelMotion:Motion = axel.get(Motion);
         var children:Children = bucket.get(Children);
         var id:Id = bucket.get(Id);
         var bucketNum:int = int(id.id.charAt(id.id.length - 1));
         for each(var carrot:Entity in children.children)
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() / 2,1,Command.create(dropCarrots,carrot)));
         }
         super.shellApi.triggerEvent("bucket_empty_" + bucketNum);
         super.shellApi.removeEvent("bucket_full_" + bucketNum);
         motion.velocity.x = 0;
         axelMotion.rotationVelocity = 0;
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,Command.create(bucketMove,bucket,bucketDisplay,axel,2)));
      }
      
      private function dropCarrots(carrot:Entity) : void
      {
         var threshold:Threshold = null;
         var carrotMotion:Motion = new Motion();
         threshold = new Threshold("y",">");
         carrotMotion = carrot.get(Motion);
         carrotMotion.acceleration.y = 450;
         carrotMotion.maxVelocity = new Point(0,700);
         threshold.threshold = 235;
         threshold.entered.add(Command.create(stopCarrot,carrot));
         carrot.add(threshold);
      }
      
      private function bucketMove(bucket:Entity, bucketDisplay:Entity, axel:Entity, state:uint) : void
      {
         var motion:Motion = bucket.get(Motion);
         var spatial:Spatial = bucket.get(Spatial);
         var axelMotion:Motion = axel.get(Motion);
         var threshold:Threshold = new Threshold("x",">");
         if(state == 1)
         {
            resetCarrots(bucket);
            motion.velocity.x = 100;
            axelMotion.rotationVelocity = 100;
            threshold.threshold = 1705;
            threshold.entered.addOnce(Command.create(bucketReachedMidpoint,bucket,bucketDisplay,axel));
            bucket.add(threshold);
         }
         else if(state == 2)
         {
            motion.velocity.x = 100;
            axelMotion.rotationVelocity = 100;
            threshold.threshold = 3411;
            threshold.entered.addOnce(Command.create(bucketMove,bucket,bucketDisplay,axel,3));
            bucket.add(threshold);
         }
         else if(state == 3)
         {
            spatial.x = 0;
            bucketMove(bucket,bucketDisplay,axel,1);
         }
      }
      
      private function onCarrotLoaded(asset:DisplayObjectContainer, bucket:Entity, bucketDisplay:Entity) : void
      {
         var display:Display = bucketDisplay.get(Display);
         var spatial:Spatial = bucket.get(Spatial);
         var children:Children = bucket.get(Children);
         var sleep:Sleep = new Sleep();
         sleep.ignoreOffscreenSleep = true;
         var carrot:Entity = EntityUtils.createMovingEntity(this,asset,MovieClip(display.displayObject).carrotContainer);
         var carrotDisplay:Display = carrot.get(Display);
         var carrotSpatial:Spatial = carrot.get(Spatial);
         var carrotMotion:Motion = carrot.get(Motion);
         carrotMotion.velocity.y = 0;
         carrotMotion.acceleration.y = 0;
         carrotSpatial.x = Math.random() * 100 - 50;
         carrotSpatial.y = 0;
         carrotSpatial.rotation = Math.random() * 360;
         carrot.add(sleep);
         children.children.push(carrot);
      }
      
      private function stopCarrot(carrot:Entity) : void
      {
         var carrotSpatial:Spatial = carrot.get(Spatial);
         var sleep:Sleep = carrot.get(Sleep);
         carrot.remove(Threshold);
         carrot.remove(Motion);
         sleep.sleeping = true;
      }
      
      private function resetCarrots(bucket:Entity) : void
      {
         var carrotMotion:Motion = null;
         var children:Children = bucket.get(Children);
         var bucketNum:Number = bucket.get(Number);
         var carrotSpatial:Spatial = new Spatial();
         var carrotDisplay:Display = new Display();
         var sleep:Sleep = new Sleep();
         for each(var carrot:Entity in children.children)
         {
            carrotMotion = new Motion();
            carrot.add(carrotMotion);
            carrotDisplay = carrot.get(Display);
            carrotSpatial = carrot.get(Spatial);
            sleep = carrot.get(Sleep);
            sleep.sleeping = false;
            carrotMotion.velocity.y = 0;
            carrotMotion.acceleration.y = 0;
            carrotSpatial.x = Math.random() * 100 - 50;
            carrotSpatial.y = 0;
            carrotSpatial.rotation = Math.random() * 360;
         }
         super.shellApi.removeEvent("bucket_empty_" + bucketNum);
         super.shellApi.triggerEvent("bucket_full_" + bucketNum);
      }
      
      private function createBunnyCam(enabled:Boolean) : void
      {
         var threshold:Threshold = null;
         _bunnyCam = EntityUtils.createMovingEntity(this,super.getAsset("bunnyCam.swf",true) as MovieClip,super._hitContainer);
         EntityUtils.position(_bunnyCam,837,1272);
         bunnyCamActive(false);
         if(enabled)
         {
            threshold = new Threshold("y",">",_bunnyCam,-400);
            threshold.entered.addOnce(bunnyCamStart);
            super.player.add(threshold);
         }
      }
      
      private function bunnyCamStart() : void
      {
         _bunnyCam.remove(Threshold);
         bunnyCamActive(true);
         _bunnyCam.add(new Id("bunnyCam"));
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(_bunnyCam);
         super.shellApi.triggerEvent("cam_active");
         var spatial:Spatial = super.player.get(Spatial);
         var spring:Spring = new Spring(spatial,0.6,0.09);
         spring.offsetY = -200;
         spring.startPositioned = false;
         spring.rotateByVelocity = true;
         spring.rotateRatio = 0.5;
         spring.threshold = 8;
         spring.reachedLeader.addOnce(onReachedPlayer);
         _bunnyCam.add(spring);
      }
      
      private function onReachedPlayer() : void
      {
         var audioGroup:AudioGroup = null;
         _bunnyCam.remove(Spring);
         EntityUtils.stopFollowTarget(_bunnyCam);
         if(!_caught)
         {
            _caught = true;
            Timeline(_zap.get(Timeline)).gotoAndPlay("start");
            _zap.add(new Id("zap"));
            audioGroup = super.getGroupById("audioGroup") as AudioGroup;
            audioGroup.addAudioToEntity(_zap);
            super.shellApi.triggerEvent("player_caught");
            _transportGroup.transportOut(player);
         }
      }
      
      private function bunnyCamActive(bool:Boolean) : void
      {
         var displayObject:MovieClip = EntityUtils.getDisplayObject(_bunnyCam) as MovieClip;
         if(!bool)
         {
            displayObject.content.visible = false;
            displayObject.content.ear_R.visible = false;
            displayObject.content.ear_L.visible = false;
            displayObject.content.head.siren.visible = false;
            displayObject.content.zap.visible = false;
            displayObject.content.ear_R.stop();
            displayObject.content.ear_L.stop();
            displayObject.content.head.siren.stop();
            displayObject.content.zap.stop();
         }
         else
         {
            displayObject.content.visible = true;
            displayObject.content.ear_R.visible = true;
            displayObject.content.ear_L.visible = true;
            displayObject.content.head.siren.visible = true;
            displayObject.content.zap.visible = true;
            TimelineUtils.convertClip(displayObject.content.ear_R,this,null,_bunnyCam);
            TimelineUtils.convertClip(displayObject.content.ear_L,this,null,_bunnyCam);
            TimelineUtils.convertClip(displayObject.content.head.siren,this,null,_bunnyCam);
            _zap = TimelineUtils.convertClip(displayObject.content.zap,this,null,_bunnyCam);
         }
      }
   }
}

