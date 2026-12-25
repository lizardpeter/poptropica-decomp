package game.scenes.shrink.bedroomShrunk02
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.RectangularCollider;
   import game.components.entity.collider.SceneObjectCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.EntityIdList;
   import game.components.hit.Hazard;
   import game.components.hit.HitTest;
   import game.components.hit.Mover;
   import game.components.hit.Platform;
   import game.components.hit.Wall;
   import game.components.motion.FollowTarget;
   import game.components.motion.Mass;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.motion.SceneObjectCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.LabelHandler;
   import game.data.animation.entity.character.PourPitcher;
   import game.data.scene.hit.MovingHitData;
   import game.scenes.backlot.extSoundStage2.Swing;
   import game.scenes.backlot.extSoundStage2.SwingSystem;
   import game.scenes.shrink.ShrinkEvents;
   import game.scenes.shrink.bedroomShrunk02.Particles.DustParticle;
   import game.scenes.shrink.bedroomShrunk02.Particles.VentParticle;
   import game.scenes.shrink.bedroomShrunk02.PendulumSystem.Pendulum;
   import game.scenes.shrink.bedroomShrunk02.PendulumSystem.PendulumSystem;
   import game.scenes.shrink.bedroomShrunk02.Popups.MorseCode;
   import game.scenes.shrink.bedroomShrunk02.Popups.TelescopePopup;
   import game.scenes.shrink.bedroomShrunk02.SeaMonkeySystem.SeaMonkey;
   import game.scenes.shrink.bedroomShrunk02.SeaMonkeySystem.SeaMonkeySystem;
   import game.scenes.shrink.bedroomShrunk02.SideFanSystem.SideFan;
   import game.scenes.shrink.bedroomShrunk02.SideFanSystem.SideFanSystem;
   import game.scenes.shrink.bedroomShrunk02.TelescopeSystem.Telescope;
   import game.scenes.shrink.bedroomShrunk02.TelescopeSystem.TelescopeSystem;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeck;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeckSystem;
   import game.scenes.shrink.shared.Systems.PressSystem.Press;
   import game.scenes.shrink.shared.Systems.PressSystem.PressSystem;
   import game.scenes.shrink.shared.Systems.TipSystem.Tip;
   import game.scenes.shrink.shared.Systems.TipSystem.TipSystem;
   import game.scenes.shrink.shared.Systems.WalkToTurnDialSystem.WalkToTurnDial;
   import game.scenes.shrink.shared.Systems.WalkToTurnDialSystem.WalkToTurnDialSystem;
   import game.scenes.shrink.shared.Systems.WeakLiftSystem.WeakLift;
   import game.scenes.shrink.shared.Systems.WeakLiftSystem.WeakLiftSystem;
   import game.scenes.shrink.shared.groups.ShrinkScene;
   import game.systems.hit.HitTestSystem;
   import game.systems.hit.MoverHitSystem;
   import game.systems.hit.MovingHitSystem;
   import game.systems.hit.SceneObjectHitRectSystem;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class BedroomShrunk02 extends ShrinkScene
   {
      
      private var _shrinkEvents:ShrinkEvents;
      
      private var _bladeHazard:Hazard;
      
      private var _trashPositions:Vector.<Point>;
      
      private var _sceneObjectCreator:SceneObjectCreator;
      
      private var _dustArray:Array;
      
      private var _topData:BitmapData;
      
      private var _sideData:BitmapData;
      
      private var skew:Boolean = false;
      
      private const FAN_SOUND:String = "effects/fan_engine_01_L.mp3";
      
      private const PENDULUM_TAP:String = "effects/metal_ball_tap_0";
      
      public function BedroomShrunk02()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/shrink/bedroomShrunk02/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function destroy() : void
      {
         var i:int = 0;
         if(_dustArray)
         {
            for(i = 0; i < _dustArray.length; )
            {
               _dustArray[i].dispose();
               i++;
            }
            _dustArray = null;
         }
         if(_topData)
         {
            _topData.dispose;
         }
         if(_sideData)
         {
            _sideData.dispose;
         }
         super.destroy();
      }
      
      override protected function addBaseSystems() : void
      {
         super.addBaseSystems();
         addSystem(new MoverHitSystem(),10);
         addSystem(new SceneObjectHitRectSystem());
         addSystem(new SceneObjectMotionSystem(),15);
         addSystem(new PressSystem());
         addSystem(new HitTheDeckSystem());
         addSystem(new WalkToTurnDialSystem());
         addSystem(new TelescopeSystem());
         addSystem(new MovingHitSystem());
         addSystem(new WeakLiftSystem());
         addSystem(new HitTestSystem());
         addSystem(new TipSystem());
         addSystem(new SideFanSystem());
         addSystem(new SeaMonkeySystem());
         addSystem(new SwingSystem(player));
         addSystem(new PendulumSystem());
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _shrinkEvents = events as ShrinkEvents;
         _sceneObjectCreator = new SceneObjectCreator();
         player.add(new SceneObjectCollider());
         player.add(new RectangularCollider());
         player.add(new Mass(100));
         setUpPendulums();
         setUpSeaMonkies();
         setUpDust();
         setUpFan();
         setUpTrash();
         setUpBalloons();
         setUpPins();
         setUpMorseKey();
         setUpTelescope();
         setUpSchoolNote();
         setUpBall();
         if(!shellApi.checkEvent("got_shrunken"))
         {
            SceneUtil.lockInput(this);
            shellApi.triggerEvent("got_shrunken",true);
         }
      }
      
      private function setUpBall() : void
      {
         var clip:MovieClip = _hitContainer["tennisBall"];
         BitmapUtils.convertContainer(clip);
         var ball:Entity = _sceneObjectCreator.createCircle(clip,0.7,_hitContainer,NaN,NaN,null,null,sceneData.bounds,this,null,null,150);
         ball.add(new WallCollider()).add(new PlatformCollider());
         MotionBounds(ball.get(MotionBounds)).box.left = 350;
      }
      
      override public function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "look_at_blimp")
         {
            SceneUtil.setCameraTarget(this,getEntityById("doorMap"));
            SceneUtil.addTimedEvent(this,new TimedEvent(3,1,returnToGame));
         }
         if(event == "message_1_pt2")
         {
            if(!shellApi.checkHasItem("thumb_drive"))
            {
               Dialog(player.get(Dialog)).sayById("message_1_pt2");
            }
         }
         if(event == "look_away_telescope")
         {
            if(nearSchoolCoordinates(getEntityById("telescope").get(Telescope)))
            {
               if(shellApi.checkEvent("cj_at_school"))
               {
                  if(!shellApi.checkHasItem("morse_code"))
                  {
                     Dialog(player.get(Dialog)).sayById("cantDecipher");
                  }
               }
               else
               {
                  Dialog(player.get(Dialog)).sayById("scienceRoom");
               }
            }
            else if(shellApi.checkEvent("cj_at_school"))
            {
               Dialog(player.get(Dialog)).sayById("wrongCoordinates");
            }
         }
         super.onEventTriggered(event,makeCurrent,init,removeEvent);
      }
      
      private function setUpSchoolNote() : void
      {
         var clip:MovieClip = _hitContainer["schoolNote"];
         BitmapUtils.convertContainer(clip);
         var note:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         var interaction:Interaction = InteractionCreator.addToEntity(note,["click"],clip);
         interaction.click.add(thatsHerSchool);
         ToolTipCreator.addToEntity(note);
         Display(note.get(Display)).alpha = 0;
      }
      
      private function thatsHerSchool(entity:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("thatsHerSchool");
      }
      
      private function setUpTelescope() : void
      {
         var i:int = 0;
         var dial:Entity = null;
         var clip:MovieClip = _hitContainer["telescope"];
         if(!PlatformUtils.isDesktop)
         {
            convertContainer(clip["body"],PerformanceUtils.defaultBitmapQuality);
         }
         var telescope:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         var scope:Telescope = new Telescope(-15,0.25);
         telescope.add(new Id("telescope")).add(scope);
         Display(telescope.get(Display)).moveToBack();
         var offsets:Array = [new Point(0,-75),new Point(-50,-110),new Point(50,-110),new Point(240,-120)];
         var collider:Entity = getEntityById("teleHit");
         setUpHit(collider);
         var follow:FollowTarget = new FollowTarget(telescope.get(Spatial),1,false,true);
         follow.properties = new Vector.<String>();
         follow.properties.push("x","y","rotation");
         follow.offset = offsets[0];
         collider.add(follow);
         collider = getEntityById("scopeHit");
         setUpHit(collider);
         follow = new FollowTarget(telescope.get(Spatial),1,false,true);
         follow.properties = new Vector.<String>();
         follow.properties.push("x","y","rotation");
         follow.offset = offsets[3];
         InteractionCreator.addToEntity(collider,["click"]);
         var interaction:SceneInteraction = new SceneInteraction();
         interaction.offsetY = -100;
         interaction.minTargetDelta = new Point(25,100);
         interaction.reached.addOnce(Command.create(lookInTelescope,scope));
         interaction.validCharStates = new <String>["stand"];
         collider.add(follow).add(interaction);
         ToolTipCreator.addToEntity(collider);
         for(i = 1; i <= 2; )
         {
            collider = getEntityById("collider" + i);
            setUpHit(collider);
            dial = EntityUtils.createSpatialEntity(this,clip["dial" + i],clip);
            dial.add(new WalkToTurnDial(collider,true,false,100,0,-0.1)).add(new Id("dial" + i));
            Display(dial.get(Display)).moveToBack();
            collider.add(new SceneInteraction());
            InteractionCreator.addToEntity(collider,["click"]);
            interaction = collider.get(SceneInteraction);
            interaction.offsetY = -150;
            ToolTipCreator.addToEntity(collider);
            follow = new FollowTarget(telescope.get(Spatial),1,false,true);
            follow.properties = new Vector.<String>();
            follow.properties.push("x","y","rotation");
            follow.offset = offsets[i];
            collider.add(follow);
            scope.dials.push(dial.get(WalkToTurnDial));
            scope.displays.push(TextUtils.refreshText(clip["fldValue" + i],"Orange Kid"));
            i++;
         }
      }
      
      private function setUpHit(entity:Entity) : void
      {
         var display:Display = entity.get(Display);
         display.isStatic = false;
         display.visible = true;
         display.alpha = 0;
      }
      
      private function nearSchoolCoordinates(telescope:Telescope) : Boolean
      {
         var PS_X:int = 87;
         var PS_Y:int = 16;
         var difference:Point = new Point(PS_X - telescope.dials[0].value,PS_Y - telescope.dials[1].value);
         if(Math.abs(difference.x) <= 1 && Math.abs(difference.y) <= 1)
         {
            return true;
         }
         return false;
      }
      
      private function lookInTelescope(player:Entity, scope:Entity, telescope:Telescope) : void
      {
         if(nearSchoolCoordinates(telescope))
         {
            if(shellApi.checkEvent("cj_at_school") && shellApi.checkHasItem("morse_code"))
            {
               if(!shellApi.checkEvent("got_cjs_message_01") || !shellApi.checkEvent("got_cjs_message_02") && shellApi.checkEvent("flushed_thumb_drive"))
               {
                  addChildGroup(new MorseCode(overlayContainer));
               }
               else if(!shellApi.checkEvent("flushed_thumb_drive"))
               {
                  Dialog(player.get(Dialog)).sayById("message_1");
               }
               else
               {
                  Dialog(player.get(Dialog)).sayById("message_2");
               }
            }
            else
            {
               addChildGroup(new TelescopePopup(overlayContainer,telescope.dials[0].value,telescope.dials[1].value));
            }
         }
         else
         {
            addChildGroup(new TelescopePopup(overlayContainer,telescope.dials[0].value,telescope.dials[1].value));
         }
         addTelescopeInteraction();
      }
      
      private function addTelescopeInteraction(... args) : void
      {
         var scopeHit:Entity = getEntityById("scopeHit");
         var scope:Telescope = getEntityById("telescope").get(Telescope);
         SceneInteraction(scopeHit.get(SceneInteraction)).reached.addOnce(Command.create(lookInTelescope,scope));
      }
      
      private function setUpMorseKey() : void
      {
         var clip:MovieClip = _hitContainer["morseKey"];
         var morseKey:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         var interaction:Interaction = InteractionCreator.addToEntity(morseKey,["click"],clip);
         interaction.click.add(getKey);
         ToolTipCreator.addToEntity(morseKey);
         Display(morseKey.get(Display)).alpha = 0;
         if(shellApi.checkHasItem("morse_code"))
         {
            removeEntity(morseKey);
         }
      }
      
      private function getKey(entity:Entity) : void
      {
         removeEntity(entity);
         shellApi.getItem("morse_code",null,true);
      }
      
      private function setUpPins() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var pin:Entity = null;
         var interaction:SceneInteraction = null;
         for(i = 1; i <= 8; )
         {
            clip = _hitContainer["pin" + i];
            pin = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            pin.add(new SceneInteraction()).add(new Id("pin" + i));
            InteractionCreator.addToEntity(pin,["click"],clip);
            interaction = pin.get(SceneInteraction);
            interaction.offsetY = -125;
            ToolTipCreator.addToEntity(pin);
            Display(pin.get(Display)).alpha = 0;
            i++;
         }
      }
      
      private function setUpBalloons() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var balloon:Entity = null;
         var rope:Entity = null;
         var moveData:MovingHitData = null;
         var ropeSpatial:Spatial = null;
         var start:Point = null;
         var mover:Mover = null;
         var followTarget:FollowTarget = null;
         for(i = 1; i <= 2; )
         {
            clip = _hitContainer["balloonVector" + i];
            balloon = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            rope = getEntityById("rope" + i);
            Display(rope.get(Display)).isStatic = false;
            rope.add(new Motion());
            moveData = new MovingHitData();
            moveData.velocity = 25;
            moveData.loop = true;
            ropeSpatial = rope.get(Spatial);
            start = new Point(ropeSpatial.x,ropeSpatial.y);
            moveData.points = [start,new Point(start.x,start.y + 100)];
            mover = new Mover();
            mover.velocity = new Point(0,moveData.velocity);
            moveData.reachedPoint.add(Command.create(changeMoverVelocity,mover));
            rope.add(moveData).add(mover);
            Display(rope.get(Display)).alpha = 0;
            followTarget = new FollowTarget();
            followTarget.target = ropeSpatial;
            followTarget.rate = 1;
            balloon.add(followTarget);
            i++;
         }
      }
      
      private function changeMoverVelocity(mover:Mover) : void
      {
         mover.velocity.y *= -1;
      }
      
      private function setUpTrash() : void
      {
         var interaction:Interaction = null;
         var hit:Entity = null;
         var follow:FollowTarget = null;
         var tip:Tip = null;
         var moveData:MovingHitData = null;
         var paper:Entity = null;
         var paperSpatial:Spatial = null;
         var position:Point = null;
         var i:int = 0;
         var vent:Entity = null;
         var particle:VentParticle = null;
         var ventParticle:Entity = null;
         _trashPositions = new Vector.<Point>();
         var lowestPoint:Number = 1750;
         var spacing:Number = -150;
         var waveHeight:Number = 100;
         var clip:MovieClip = _hitContainer["garbage"];
         var garbage:Entity = EntityUtils.createMovingEntity(this,clip,_hitContainer);
         clip = _hitContainer["trashHit"];
         if(shellApi.checkEvent("tipped_trash"))
         {
            _hitContainer.removeChild(clip);
            Spatial(garbage.get(Spatial)).rotation = -90;
            removeEntity(getEntityById("trashCanStand"));
         }
         else
         {
            getEntityById("trashCanTipped").remove(Platform);
            hit = _sceneObjectCreator.createBox(clip,0,_hitContainer,NaN,NaN,null,null,sceneData.bounds,this,null,null,200);
            follow = new FollowTarget(garbage.get(Spatial),1,false,true);
            follow.offset = new Point(clip.width / 2,-clip.height / 2);
            hit.add(follow).add(new HitTest()).add(new EntityIdList()).add(new Id(clip.name));
            Display(hit.get(Display)).alpha = 0;
            tip = new Tip(hit.get(HitTest),this,-45);
            tip.tipped.add(tipTrash);
            garbage.add(tip);
         }
         i = 1;
         while(i <= 4)
         {
            clip = _hitContainer["paper" + i];
            paper = EntityUtils.createMovingEntity(this,clip,_hitContainer);
            paper.add(new EntityIdList());
            Display(paper.get(Display)).moveToBack();
            TimelineUtils.convertClip(clip,this,paper,null,false);
            Timeline(paper.get(Timeline)).gotoAndStop(i % 3);
            paperSpatial = paper.get(Spatial);
            position = new Point(paperSpatial.x,paperSpatial.y);
            _trashPositions.push(position);
            moveData = new MovingHitData();
            moveData.velocity = 100;
            moveData.loop = true;
            moveData.pause;
            moveData.pause = !shellApi.checkEvent("vent_on");
            moveData.points = [new Point(position.x,lowestPoint + spacing * i),new Point(position.x,lowestPoint + spacing * i - waveHeight)];
            paper.add(moveData).add(new WeakLift(0.5,moveData)).add(new Id("paper" + i));
            if(!shellApi.checkEvent("tipped_trash"))
            {
               moveData.pause = true;
               Display(paper.get(Display)).visible = false;
               paperSpatial.x = Spatial(garbage.get(Spatial)).x - clip.width / 2;
            }
            else
            {
               paper.add(new Platform());
            }
            i++;
         }
         clip = _hitContainer["vent"];
         if(!shellApi.checkEvent("vent_on"))
         {
            _hitContainer.removeChild(clip);
            clip = _hitContainer["heatVent"];
            vent = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            interaction = InteractionCreator.addToEntity(vent,["click"],clip);
            interaction.click.add(ventsOff);
            ToolTipCreator.addToEntity(vent);
            Display(vent.get(Display)).alpha = 0;
         }
         else
         {
            vent = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            Display(vent.get(Display)).moveToBack();
            if(PerformanceUtils.qualityLevel >= 40)
            {
               particle = new VentParticle();
               particle.init();
               ventParticle = EmitterCreator.create(this,_hitContainer["vent"],particle,0,0,null,"ventParticle");
               animateVent(vent);
            }
            clip = _hitContainer["heatVent"];
            _hitContainer.removeChild(clip);
         }
      }
      
      private function animateVent(vent:Entity) : void
      {
         skew = !skew;
         var scale:Number = 1;
         if(skew)
         {
            scale = 0.95;
         }
         TweenUtils.entityTo(vent,Spatial,1,{
            "scaleX":scale,
            "ease":Linear.easeNone,
            "onComplete":animateVent,
            "onCompleteParams":[vent]
         });
      }
      
      private function ventsOff(entity:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("vent_clicked");
      }
      
      private function tipTrash(trash:Entity) : void
      {
         var i:int = 0;
         var paper:Entity = null;
         shellApi.completeEvent("tipped_trash");
         removeEntity(getEntityById("trashCanStand"));
         removeEntity(getEntityById("trashHit"));
         trash.remove(Tip);
         getEntityById("trashCanTipped").add(new Platform());
         for(i = 0; i < 4; )
         {
            paper = getEntityById("paper" + (i + 1));
            Display(paper.get(Display)).visible = true;
            paper.add(new Platform());
            TweenUtils.entityTo(paper,Spatial,2,{
               "x":_trashPositions[i].x,
               "y":_trashPositions[i].y
            });
            if(shellApi.checkEvent("vent_on"))
            {
               MovingHitData(paper.get(MovingHitData)).pause = false;
            }
            i++;
         }
      }
      
      private function setUpDust() : void
      {
         var dustAsset:MovieClip = null;
         var number:int = 0;
         _dustArray = [];
         for(number = 1; number < 3; )
         {
            dustAsset = _hitContainer["dustball" + number];
            _dustArray.push(BitmapUtils.createBitmapData(dustAsset));
            number++;
         }
         var dustPart:DustParticle = new DustParticle();
         dustPart.init(_dustArray);
         var dust:Entity = EmitterCreator.create(this,_hitContainer["dirtContainer"],dustPart,0,0,null,"dust",null,false);
         var dirt:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["dirt"],_hitContainer);
         dirt.add(new Id("dirt"));
         Display(dirt.get(Display)).moveToBack();
         var thumbDrive:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["thumbDrive"],_hitContainer);
         thumbDrive.add(new Id("thumbDrive")).add(new HitTheDeck(player.get(Spatial),100));
         Display(thumbDrive.get(Display)).moveToBack();
         HitTheDeck(thumbDrive.get(HitTheDeck)).duck.add(getThumbDrive);
         if(shellApi.checkItemEvent("thumb_drive"))
         {
            removeEntity(thumbDrive);
            removeEntity(dirt);
         }
      }
      
      private function getThumbDrive(thumbDrive:Entity) : void
      {
         removeEntity(thumbDrive,true);
         shellApi.getItem("thumb_drive",null,true);
      }
      
      private function setUpFan() : void
      {
         var sideFan:SideFan = new SideFan(52.5,187.5,720,20,0.975,shellApi.checkEvent("fan_on"));
         super.loadFile("fan_blade.swf",onBladeLoaded,sideFan);
      }
      
      private function cantPush(button:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("cantReach");
      }
      
      private function pressed(entity:Entity) : void
      {
         var press:Press = entity.get(Press);
         press.locked = true;
         shellApi.completeEvent("fan_down");
         var button:Entity = getEntityById("fanButton");
         Interaction(button.get(Interaction)).click.remove(cantPush);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.reached.add(turnFanOnAndOff);
         sceneInteraction.validCharStates = new <String>["stand"];
         sceneInteraction.offsetX = -50;
         sceneInteraction.autoSwitchOffsets = false;
         button.add(sceneInteraction);
      }
      
      private function turnFanOnAndOff(player:Entity, button:Entity) : void
      {
         var onComplete:LabelHandler = null;
         if(!shellApi.checkEvent("fan_down") || CurrentHit(player.get(CurrentHit)).hit != getEntityById("plug"))
         {
            return;
         }
         if(shellApi.checkEvent("fan_on"))
         {
            shellApi.removeEvent("fan_on");
         }
         else
         {
            shellApi.completeEvent("fan_on");
         }
         CharUtils.setDirection(player,true);
         CharUtils.setAnim(player,PourPitcher);
         var time:Timeline = player.get(Timeline);
         var fan:Entity = getEntityById("fan");
         var audio:Audio = fan.get(Audio);
         if(shellApi.checkEvent("fan_on"))
         {
            audio.play(FAN_SOUND,true,"position");
            if(getEntityById("thumbDrive") != null)
            {
               onComplete = time.handleLabel("ending",lookAtThumbDrive);
            }
         }
         else
         {
            audio.stop(FAN_SOUND,"effects");
         }
         if(onComplete == null)
         {
            time.handleLabel("ending",returnToGame);
         }
         setFanState(fan.get(SideFan),getEntityById("bladeHit"));
      }
      
      private function lookAtThumbDrive() : void
      {
         var thumbDrive:Entity = getEntityById("thumbDrive");
         HitTheDeck(thumbDrive.get(HitTheDeck)).ignoreProjectile = false;
         SceneUtil.lockInput(this);
         SceneUtil.setCameraTarget(this,thumbDrive);
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,returnToGame));
      }
      
      private function returnToGame() : void
      {
         FSMControl(player.get(FSMControl)).active = true;
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
      }
      
      private function setFanState(fan:SideFan, bladeCollider:Entity) : void
      {
         var dirt:Entity = null;
         fan.on = shellApi.checkEvent("fan_on");
         var emitter:Emitter = getEntityById("dust").get(Emitter);
         if(!shellApi.checkEvent("fan_on"))
         {
            bladeCollider.remove(Hazard);
            bladeCollider.add(new Wall());
            emitter.emitter.counter.stop();
         }
         else
         {
            bladeCollider.add(_bladeHazard);
            bladeCollider.remove(Wall);
            emitter.start = true;
            emitter.emitter.counter.resume();
         }
         if(!shellApi.checkEvent("fan_down"))
         {
            emitter.emitter.counter.stop();
         }
         else if(shellApi.checkEvent("fan_on"))
         {
            dirt = getEntityById("dirt");
            if(dirt != null)
            {
               removeEntity(dirt);
            }
         }
      }
      
      private function onBladeLoaded(asset:DisplayObjectContainer, sideFan:SideFan) : void
      {
         var sceneInteraction:SceneInteraction = null;
         var sideBlade:Entity = null;
         var topBlade:Entity = null;
         var sprite:Sprite = null;
         var i:int = 0;
         var clip:MovieClip = _hitContainer["fan"];
         if(PlatformUtils.isMobileOS)
         {
            convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
         }
         var fan:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         fan.add(new Id("fan")).add(new Audio()).add(new AudioRange(1000,0,1,Quad.easeOut));
         var button:Entity = EntityUtils.createSpatialEntity(this,clip.fanButton,_hitContainer);
         button.add(new Id("fanButton"));
         var interaction:Interaction = InteractionCreator.addToEntity(button,["click"],clip.fanButton);
         if(shellApi.checkEvent("fan_down"))
         {
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.add(turnFanOnAndOff);
            sceneInteraction.validCharStates = new <String>["stand"];
            sceneInteraction.offsetX = -50;
            sceneInteraction.autoSwitchOffsets = false;
            button.add(sceneInteraction);
         }
         else
         {
            interaction.click.add(cantPush);
         }
         ToolTipCreator.addToEntity(button);
         button.add(new FollowTarget(fan.get(Spatial)));
         FollowTarget(button.get(FollowTarget)).offset = new Point(-166,0);
         Display(button.get(Display)).alpha = 0;
         clip = asset as MovieClip;
         _sideData = BitmapUtils.createBitmapData(clip.sideBlade);
         _topData = BitmapUtils.createBitmapData(clip.topBlade);
         var spatial:Spatial = fan.get(Spatial);
         for(i = 0; i < 4; )
         {
            sprite = BitmapUtils.createBitmapSprite(clip.sideBlade,1,null,true,0,_sideData);
            sprite.x = spatial.x;
            sprite.y = spatial.y;
            sideBlade = EntityUtils.createSpatialEntity(this,sprite,_hitContainer);
            sprite = BitmapUtils.createBitmapSprite(clip.topBlade,1,null,true,0,_topData);
            sprite.x = spatial.x;
            sprite.y = spatial.y;
            topBlade = EntityUtils.createSpatialEntity(this,sprite,_hitContainer);
            sideFan.addBlade(sideBlade,topBlade);
            i++;
         }
         fan.add(sideFan);
         var fanCollider:Entity = getEntityById("fanCollider");
         fanCollider.add(new FollowTarget(fan.get(Spatial)));
         FollowTarget(fanCollider.get(FollowTarget)).offset = new Point(-50,-40);
         Display(fanCollider.get(Display)).isStatic = false;
         EntityUtils.visible(fanCollider,false);
         fan.add(new Press(new Point(1300,1610),fanCollider,100,0)).add(new Motion());
         if(shellApi.checkEvent("fan_down"))
         {
            Press(fan.get(Press)).setPosition(fan.get(Spatial));
         }
         Display(fan.get(Display)).moveToBack();
         Press(fan.get(Press)).pressed.add(pressed);
         var bladeCollider:Entity = getEntityById("bladeHit");
         _bladeHazard = bladeCollider.get(Hazard);
         bladeCollider.remove(Hazard);
         bladeCollider.add(new FollowTarget(fan.get(Spatial)));
         Display(bladeCollider.get(Display)).isStatic = false;
         EntityUtils.visible(bladeCollider,false);
         setFanState(fan.get(SideFan),bladeCollider);
      }
      
      private function setUpSeaMonkies() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var seaMonkey:Entity = null;
         var tank:MovieClip = _hitContainer["seaBox"];
         for(i = 1; i <= 3; )
         {
            clip = _hitContainer["seaMonkey" + i];
            if(PlatformUtils.isMobileOS)
            {
               convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            }
            seaMonkey = EntityUtils.createMovingEntity(this,clip,_hitContainer);
            seaMonkey.add(new SeaMonkey(tank.getBounds(_hitContainer),player.get(Spatial)));
            Display(seaMonkey.get(Display)).moveToBack();
            i++;
         }
      }
      
      private function setUpPendulums() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var pendulum:Entity = null;
         var ball:Entity = null;
         for(i = 1; i <= 5; )
         {
            clip = _hitContainer["pendulum" + i];
            if(PlatformUtils.isMobileOS)
            {
               convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            }
            else
            {
               pendulum = EntityUtils.createMovingEntity(this,clip,_hitContainer);
               ball = EntityUtils.createSpatialEntity(this,clip.ball,_hitContainer);
               pendulum.add(new Swing()).add(new Pendulum(ball,90)).add(new Audio()).add(new AudioRange(1000,0,1,Quad.easeOut));
               Pendulum(pendulum.get(Pendulum)).hit.add(Command.create(triggerContact,pendulum));
            }
            i++;
         }
         Display(player.get(Display)).moveToFront();
      }
      
      private function triggerContact(pendulum:Entity) : void
      {
         Audio(pendulum.get(Audio)).play(PENDULUM_TAP + GeomUtils.randomInt(1,4) + ".mp3",false,"position");
      }
   }
}

