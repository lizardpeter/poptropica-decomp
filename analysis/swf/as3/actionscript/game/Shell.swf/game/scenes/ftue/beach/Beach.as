package game.scenes.ftue.beach
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.EntityIdList;
   import game.components.hit.Item;
   import game.components.hit.Platform;
   import game.components.hit.SeeSaw;
   import game.components.hit.ValidHit;
   import game.components.input.Input;
   import game.components.motion.Edge;
   import game.components.motion.Mass;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.animation.FSMStateCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.Dizzy;
   import game.data.character.LookData;
   import game.data.scene.characterDialog.DialogData;
   import game.data.tutorials.ShapeData;
   import game.data.tutorials.StepData;
   import game.data.tutorials.TextData;
   import game.data.ui.GestureData;
   import game.particles.emitter.PoofBlast;
   import game.scene.template.CharacterGroup;
   import game.scenes.ftue.FtueScene;
   import game.scenes.ftue.beach.components.Crab;
   import game.scenes.ftue.beach.crabStates.CrabGrabWrenchState;
   import game.scenes.ftue.beach.crabStates.CrabHideState;
   import game.scenes.ftue.beach.crabStates.CrabIdleState;
   import game.scenes.ftue.beach.crabStates.CrabStartleState;
   import game.scenes.ftue.beach.crabStates.CrabSurrenderState;
   import game.scenes.ftue.beach.crabStates.CrabWalkState;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeck;
   import game.scenes.shrink.schoolCafetorium.HitTheDeckSystem.HitTheDeckSystem;
   import game.systems.animation.FSMState;
   import game.systems.entity.character.states.touch.JumpState;
   import game.systems.hit.HitTestSystem;
   import game.systems.hit.ItemHitSystem;
   import game.systems.hit.SeeSawSystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class Beach extends FtueScene
   {
      
      private var monkey:Entity;
      
      private var crab:Entity;
      
      private var goForCrab:Boolean = false;
      
      private var currentStep:int = 1000;
      
      private const MASS1:Number = 40;
      
      private const MASS2:Number = 120;
      
      private const MASS_PLAYER:Number = 80;
      
      private const LAND:String = "sand_hard_01.mp3";
      
      private const SEE:String = "grinding_stone_03.mp3";
      
      private const SAW:String = "grinding_stone_02.mp3";
      
      private const SCURRY:String = "insect_scurry_01.mp3";
      
      private const GRAB_WRENCH:String = "metal_impact_12.mp3";
      
      private const THROW_WRENCH:String = "sand_bag_01.mp3";
      
      private var rockData:BitmapData;
      
      private const WALK:Number = 1000;
      
      private const RUN:Number = 1300;
      
      private const JUMP:Number = 1900;
      
      private const PASSED_HURDLE:Number = 2050;
      
      private const EXIT:Number = 3000;
      
      public function Beach()
      {
         super();
      }
      
      override public function destroy() : void
      {
         if(rockData)
         {
            rockData.dispose();
         }
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ftue/beach/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addSystem(new ThresholdSystem());
         addSystem(new HitTestSystem());
         addSystem(new SeeSawSystem());
         setUpMonkey();
         setupCrab();
         setUpPlayer();
         setUpTilt("tiltPlatformLeft",40,120,-30,20);
         setUpTilt("tiltPlatformRight",120,40,-20,30);
      }
      
      private function setUpTilt(tiltName:String, leftMass:Number, rightMass:Number, leftAngle:Number, rightAngle:Number) : Entity
      {
         var disp:DisplayObjectContainer = null;
         var rock:MovieClip = null;
         var entity:Entity = getEntityById(tiltName);
         if(entity == null)
         {
            disp = _hitContainer[tiltName];
            if(disp == null)
            {
               return null;
            }
            entity = EntityUtils.createSpatialEntity(this,disp).add(new Id(tiltName));
         }
         else
         {
            disp = EntityUtils.getDisplayObject(entity);
         }
         if(PlatformUtils.isMobileOS)
         {
            rock = disp["rock"];
            if(rock == null)
            {
               rock = disp.getChildAt(0)["rock"];
            }
            if(rockData == null)
            {
               rockData = BitmapUtils.createBitmapData(rock);
            }
            rock.parent.addChild(BitmapUtils.createBitmapSprite(rock,1,null,true,0,rockData));
            rock.parent.removeChild(rock);
         }
         EntityUtils.getDisplay(entity).isStatic = false;
         EntityUtils.visible(entity);
         var edge:Edge = new Edge();
         edge.unscaled = disp.getBounds(disp);
         edge.unscaled.left *= 0.1;
         edge.unscaled.right *= 0.1;
         entity.add(edge);
         entity.add(new Motion());
         if(entity.get(Platform) == null)
         {
            entity.add(new Platform());
            entity.add(new EntityIdList());
         }
         entity.remove(Sleep);
         var rightRock:Boolean = tiltName.indexOf("Right") >= 0;
         var seesaw:SeeSaw = new SeeSaw(leftMass,rightMass,leftAngle,rightAngle);
         seesaw.maxTiltReached.add(Command.create(tiltedRock,rightRock));
         seesaw.changedDirections.add(Command.create(changedRocksDirection,rightRock));
         entity.add(seesaw);
         return entity;
      }
      
      private function tiltedRock(entity:Entity, tiltedRight:Boolean, isRightRock:Boolean) : void
      {
         AudioUtils.play(this,"effects/" + "sand_hard_01.mp3");
         var crabState:Crab = crab.get(Crab);
         if(crabState == null)
         {
            return;
         }
         if(tiltedRight == isRightRock)
         {
            if(isRightRock)
            {
               crabState.rightBlocked = true;
            }
            else
            {
               crabState.leftBlocked = true;
            }
            if(isRightRock == !crabState.hidingLeft)
            {
               FSMControl(crab.get(FSMControl)).setState("jump");
            }
         }
         else if(isRightRock)
         {
            crabState.rightBlocked = false;
         }
         else
         {
            crabState.leftBlocked = false;
         }
      }
      
      private function changedRocksDirection(entity:Entity, tiltingRight:Boolean, isRightRock:Boolean) : void
      {
         if(tiltingRight == isRightRock)
         {
            AudioUtils.play(this,"effects/" + "grinding_stone_03.mp3");
         }
         else
         {
            AudioUtils.play(this,"effects/" + "grinding_stone_02.mp3");
         }
         if(goForCrab)
         {
            if(!isRightRock && !tiltingRight)
            {
               SceneUtil.lockInput(this);
               SeeSaw(entity.get(SeeSaw)).maxTiltReached.addOnce(Command.create(checkReturnControls,isRightRock));
            }
         }
      }
      
      private function checkReturnControls(entity:Entity, tiltedRight:Boolean, isRightRock:Boolean) : void
      {
         if(!isRightRock && tiltedRight)
         {
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function setUpMonkey() : void
      {
         var spatial:Spatial = null;
         monkey = getEntityById("monkey");
         monkey.add(new Mass(80));
         monkey.remove(Sleep);
         if(shellApi.checkItemEvent("wrench"))
         {
            removeEntity(monkey);
            monkey = null;
         }
         else if(shellApi.checkEvent("saved_amelia"))
         {
            spatial = monkey.get(Spatial);
            spatial.x = 3250;
            spatial.y = 675;
            CharUtils.moveToTarget(monkey,3000 + 200,800,false,thereItIs);
            SceneUtil.setCameraTarget(this,monkey,false,0.1);
            SceneUtil.lockInput(this);
            shellApi.completeEvent("followed_monkey_to_beach");
            shellApi.track("followed_monkey_to_beach");
         }
         else if(shellApi.checkEvent("control_tutorial_complete"))
         {
            removeEntity(monkey);
            monkey = null;
         }
      }
      
      private function thereItIs(entity:Entity) : void
      {
         var dialog:Dialog = monkey.get(Dialog);
         dialog.sayById("there_it_is");
         dialog.complete.addOnce(jumpOnRock);
      }
      
      private function jumpOnRock(... args) : void
      {
         goForCrab = true;
         CharUtils.moveToTarget(monkey,3000 - 100,900);
         Dialog(monkey.get(Dialog)).faceSpeaker = false;
      }
      
      private function lookAtCrab(... args) : void
      {
         SceneUtil.lockInput(this);
         SceneUtil.setCameraTarget(this,crab,false,0.1);
      }
      
      private function setupCrab() : void
      {
         var wrench:Entity = null;
         var itemSystem:ItemHitSystem = null;
         var duck:HitTheDeck = null;
         var clip:MovieClip = _hitContainer["crab"];
         if(PlatformUtils.isMobileOS)
         {
            convertContainer(clip);
         }
         crab = EntityUtils.createSpatialEntity(this,clip);
         TimelineUtils.convertClip(clip,this,crab,null,true,30);
         var interaction:SceneInteraction = new SceneInteraction();
         InteractionCreator.addToEntity(crab,["click"]);
         interaction.reached.add(grabCrab);
         interaction.minTargetDelta.x = 150;
         interaction.ignorePlatformTarget = false;
         crab.add(interaction);
         ToolTipCreator.addToEntity(crab);
         var edge:Edge = new Edge();
         edge.unscaled = clip.getBounds(clip);
         crab.add(edge);
         var hideLeft:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["crabHideLeft"]);
         var hideRight:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["crabHideRight"]);
         var crabState:Crab = new Crab(hideLeft.get(Spatial),hideRight.get(Spatial),500,false);
         if(!shellApi.checkItemEvent("wrench"))
         {
            wrench = getEntityById("wrench");
            ToolTipCreator.removeFromEntity(wrench);
            wrench.remove(Item);
            crabState.hasWrench = shellApi.checkEvent("control_tutorial_complete");
            EntityUtils.visible(wrench,!crabState.hasWrench);
            if(shellApi.checkEvent("saved_amelia"))
            {
               crab.get(Spatial).x = hideRight.get(Spatial).x;
               crabState.hidingLeft = false;
               itemSystem = getSystem(ItemHitSystem) as ItemHitSystem;
               itemSystem.gotItem.addOnce(goodJob);
            }
            else if(!crabState.hasWrench)
            {
               addSystem(new HitTheDeckSystem());
               duck = new HitTheDeck(crab.get(Spatial),50,false);
               duck.duck.add(pickUpWrench);
               wrench.add(duck);
            }
         }
         var validHits:ValidHit = new ValidHit("tiltPlatformLeft","tiltPlatformRight","sand");
         validHits.inverse = true;
         crab.add(validHits);
         crab.add(crabState);
         var charGroup:CharacterGroup = getGroupById("characterGroup") as CharacterGroup;
         charGroup.addTimelineFSM(crab,true,new <Class>[CrabIdleState,CrabWalkState,CrabStartleState,CrabGrabWrenchState,CrabHideState,CrabSurrenderState],"stand");
         charGroup.addAudio(crab);
         crab.add(new AudioRange(1000,0.1,1,Quad.easeIn));
         var fsm:FSMControl = crab.get(FSMControl);
         fsm.stateChange = new Signal();
         fsm.stateChange.add(checkState);
         crab.remove(WallCollider);
         crab.remove(Sleep);
      }
      
      private function pickUpWrench(wrench:Entity) : void
      {
         FSMControl(crab.get(FSMControl)).setState("grab");
         goForCrab = false;
         var spatial:Spatial = crab.get(Spatial);
         spatial.x = 2647;
         var time:Timeline = crab.get(Timeline);
         time.handleLabel("grab",grabbedWrench);
         removeEntity(wrench,true);
      }
      
      private function grabbedWrench() : void
      {
         AudioUtils.play(this,"effects/" + "metal_impact_12.mp3");
      }
      
      private function centerOverCrab() : void
      {
         shellApi.completeEvent("cornered_crab");
         shellApi.track("cornered_crab");
         SceneUtil.setCameraPoint(this,2600,900);
      }
      
      private function checkState(state:String, crab:Entity) : void
      {
         var audio:Audio = crab.get(Audio);
         if(state == "jump" || state == "walk")
         {
            if(!audio.isPlaying("effects/" + "insect_scurry_01.mp3"))
            {
               audio.play("effects/" + "insect_scurry_01.mp3",false,"position");
            }
         }
         if(!goForCrab)
         {
            return;
         }
         var crabState:Crab = crab.get(Crab);
         if(state == "walk")
         {
            if(crabState.startScurrying)
            {
               centerOverCrab();
            }
            else
            {
               lookAtCrab();
            }
         }
         if(state == "stand")
         {
            SceneUtil.delay(this,1,returnControls);
         }
         if(state == "run")
         {
            FSMControl(crab.get(FSMControl)).stateChange.remove(checkState);
            Timeline(crab.get(Timeline)).handleLabel("wrenchThrown",thrownWrench);
         }
      }
      
      private function thrownWrench() : void
      {
         var wrench:Entity = getEntityById("wrench");
         wrench.add(new Item());
         ToolTipCreator.addToEntity(wrench);
         AudioUtils.play(this,"effects/" + "sand_bag_01.mp3");
         var spatial:Spatial = wrench.get(Spatial);
         var poofBlast:PoofBlast = new PoofBlast();
         poofBlast.init(5,10,12696471);
         EmitterCreator.create(this,_hitContainer,poofBlast,spatial.x,spatial.y + 50);
         EntityUtils.visible(wrench);
         TweenUtils.entityTo(crab,Spatial,2,{
            "y":sceneData.bounds.bottom + 50,
            "onComplete":Command.create(removeEntity,crab)
         });
         returnControls();
         goForCrab = false;
      }
      
      private function grabCrab(player:Entity, crab:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         if(shellApi.checkEvent("cornered_crab"))
         {
            dialog.sayById("got_wrench");
         }
         else if(shellApi.checkEvent("followed_monkey_to_beach"))
         {
            dialog.sayById("crabs_hiding_monkey");
         }
         else
         {
            dialog.sayById("crabs_hiding");
         }
      }
      
      private function goodJob(... args) : void
      {
         var dialog:Dialog = monkey.get(Dialog);
         dialog.sayById("good_job");
         dialog.complete.add(nowBackToThePlane);
         SceneUtil.setCameraTarget(this,monkey,false,0.1);
         SceneUtil.lockInput(this);
      }
      
      private function nowBackToThePlane(... args) : void
      {
         var path:Vector.<Point> = new Vector.<Point>();
         path.push(new Point(3000,800),new Point(sceneData.bounds.right,650));
         CharUtils.followPath(monkey,path,monkeyLeaveScene);
      }
      
      private function setUpPlayer() : void
      {
         var spatial:Spatial = null;
         player.add(new Mass(80));
         if(!shellApi.checkEvent("control_tutorial_complete"))
         {
            shellApi.removeEvent("jumped_on_rock");
            CharUtils.setDirection(player,true);
            spatial = player.get(Spatial);
            spatial.x = 1000;
            spatial.y = 925;
            shellApi.completeEvent("woke_up_on_beach");
            shellApi.track("woke_up_on_beach");
            CharUtils.setAnim(player,Dizzy);
            SceneUtil.delay(this,2,enterMonkey);
            SceneUtil.lockInput(this);
            lockDoor(true);
            FSMControl(player.get(FSMControl)).removeState("jump");
         }
      }
      
      private function enterMonkey(... args) : void
      {
         CharUtils.moveToTarget(monkey,sceneData.startPosition.x + 100,sceneData.startPosition.y,true,wakePlayer);
      }
      
      private function wakePlayer(entity:Entity) : void
      {
         var dialog:Dialog = monkey.get(Dialog);
         dialog.sayById("r_u_ok");
         dialog.complete.add(monkeyDoneTalking);
      }
      
      private function monkeyDoneTalking(dialogData:DialogData) : void
      {
         var dialog:Dialog = player.get(Dialog);
         if(dialogData.id == "r_u_ok")
         {
            dialog.complete.addOnce(openYourEyes);
         }
         if(dialogData.id == "she_is_over_there")
         {
            moveMonkeyToRock();
         }
         if(dialogData.id == "come_on")
         {
            dialog.sayById("follow");
            SceneUtil.setCameraTarget(this,monkey,false,0.1);
            dialog.complete.addOnce(getUp);
            dialog.start.addOnce(lookBackAtPlayer);
            Dialog(monkey.get(Dialog)).complete.remove(monkeyDoneTalking);
         }
      }
      
      private function lookBackAtPlayer(... args) : void
      {
         SceneUtil.setCameraTarget(this,player,false,0.2);
      }
      
      private function openYourEyes(... args) : void
      {
         var look:LookData = SkinUtils.getPlayerLook(this);
         SkinUtils.setEyeStates(player,look.getValue("eyeState"));
      }
      
      private function getUp(... args) : void
      {
         SceneUtil.delay(this,1,showHowToMove);
         CharUtils.stateDrivenOn(player);
      }
      
      private function moveMonkeyToRock() : void
      {
         var path:Vector.<Point> = new Vector.<Point>();
         path.push(new Point(1900 - 75,900),new Point(1900 + 100,650),new Point(1900 + 275,650));
         CharUtils.followPath(monkey,path,Command.create(nowYouTry));
         SceneUtil.setCameraTarget(this,monkey,false,0.1);
         var threshold:Threshold = new Threshold("x",">");
         threshold.entered.add(Command.create(reachedThreshold,threshold));
         threshold.threshold = 1300;
         player.add(threshold);
      }
      
      private function reachedThreshold(threshold:Threshold) : void
      {
         var stateCreator:FSMStateCreator = null;
         var state:FSMState = null;
         switch(threshold.threshold)
         {
            case 1300:
               threshold.threshold = 1900;
               showHowToMove(1300);
               break;
            case 1900:
               if(!shellApi.checkEvent("jumped_on_rock"))
               {
                  stateCreator = new FSMStateCreator();
                  state = stateCreator.createCharacterState(JumpState,player,"jump");
                  FSMControl(player.get(FSMControl)).addState(state,"jump");
                  threshold.threshold = 2050;
                  showHowToMove(1900);
               }
               break;
            case 2050:
               MotionUtils.zeroMotion(player,"x");
               CharUtils.lockControls(player);
               threshold.threshold = 3000;
               shellApi.completeEvent("jumped_on_rock");
               shellApi.track("jumped_on_rock");
               jumpOffRock();
               break;
            case 3000:
               goIntoJungle();
               threshold.entered.removeAll();
         }
      }
      
      private function showHowToMove(movement:int = 1000) : void
      {
         var signal:Signal = null;
         var handler:* = null;
         var yFactor:Number = NaN;
         var xFactor:Number = NaN;
         var phrase:String = null;
         currentStep = movement;
         var spatial:Spatial = player.get(Spatial);
         var shapes:Vector.<ShapeData> = new Vector.<ShapeData>();
         var texts:Vector.<TextData> = new Vector.<TextData>();
         var gestures:Vector.<GestureData> = new Vector.<GestureData>();
         var location:Point = DisplayUtils.localToLocal(EntityUtils.getDisplayObject(player),overlayContainer);
         if(movement == 1300)
         {
            location.x += 300;
         }
         else
         {
            location.x += 100;
         }
         if(movement == 1900)
         {
            location.y -= 300;
         }
         if(movement == 3000)
         {
            location = DisplayUtils.localToLocal(EntityUtils.getDisplayObject(getEntityById("door1")),overlayContainer);
            location = location.subtract(new Point(100,100));
            gestures.push(new GestureData("moveThenClick",location,null,-1,1));
         }
         else
         {
            if(spatial.x > currentStep + 200)
            {
               return;
            }
            gestures.push(new GestureData("clickAndDrag",location,null,-1,2));
            signal = Input(shellApi.inputEntity.get(Input)).inputDown;
         }
         var platformInput:String = PlatformUtils.isMobileOS ? "tap " : "click ";
         var prefix:String = movement == 3000 ? platformInput : platformInput + "and hold ";
         switch(movement)
         {
            case 1000:
               phrase = "in front of avatar to walk.";
               yFactor = 0.5;
               xFactor = 0.5;
               break;
            case 1300:
               phrase = "further away to run.";
               yFactor = 0.5;
               xFactor = 0.75;
               break;
            case 1900:
               phrase = "above avatar to jump.";
               yFactor = 0.25;
               xFactor = 0.5;
               break;
            case 3000:
               phrase = "the edge of a scene to exit.";
               yFactor = 0.33;
               xFactor = 0.66;
         }
         shapes.push(new ShapeData("circle",location,50,50,null,null,handler,null,signal));
         texts.push(new TextData(prefix + phrase,"tutorialwhite",new Point(shellApi.viewportWidth * xFactor - 150,shellApi.viewportHeight * yFactor - 75)));
         var moveStep:StepData = new StepData("move",0.75,0,0,true,shapes,texts,null,gestures);
         tutorial.addStep(moveStep);
         tutorial.start();
         tutorial.complete.addOnce(tutFinished);
      }
      
      private function tappingDone(signal:Signal) : void
      {
         trace("done");
         signal.dispatch();
      }
      
      private function tutFinished(group:DisplayGroup) : void
      {
         if(currentStep == 3000)
         {
            SceneInteraction(getEntityById("door1").get(SceneInteraction)).activated = true;
            shellApi.completeEvent("control_tutorial_complete");
            shellApi.track("control_tutorial_complete");
            return;
         }
         var input:Input = shellApi.inputEntity.get(Input);
         input.inputActive = input.inputStateDown = true;
      }
      
      private function jumpOffRock() : void
      {
         goForCrab = true;
         CharUtils.moveToTarget(monkey,3000 - 85,750).setDirectionOnReached("left");
         SeeSaw(getEntityById("tiltPlatformRight").get(SeeSaw)).maxTiltReached.addOnce(startleCrab);
         SceneUtil.setCameraTarget(this,monkey,false,0.1);
         SceneUtil.lockInput(this);
      }
      
      private function startleCrab(... args) : void
      {
         SceneUtil.delay(this,5,jumpOnToSolidGround);
      }
      
      private function jumpOnToSolidGround() : void
      {
         SceneUtil.setCameraTarget(this,monkey,false,0.1);
         CharUtils.moveToTarget(monkey,3000 + 200,700,false,Command.create(nowYouTry,Command.create(showHowToMove,1900),returnControls));
      }
      
      private function goIntoJungle() : void
      {
         CharUtils.moveToTarget(monkey,sceneData.bounds.right,650,true,monkeyLeaveScene);
         SceneUtil.lockInput(this);
      }
      
      private function monkeyLeaveScene(entity:Entity) : void
      {
         removeEntity(monkey);
         monkey = null;
         if(!shellApi.checkEvent("control_tutorial_complete"))
         {
            showHowToMove(3000);
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("did_it");
         }
         lockDoor(false);
         returnControls();
      }
      
      private function lockDoor(lock:Boolean) : void
      {
         var door:Entity = getEntityById("door1");
         Interaction(door.get(Interaction)).lock = lock;
         if(lock)
         {
            ToolTipCreator.removeFromEntity(door);
         }
         else
         {
            ToolTipCreator.addToEntity(door,"exitRight","GO RIGHT",new Point(-100,-200));
         }
      }
      
      private function nowYouTry(entity:Entity, gestureMethod:Function = null, onComplete:Function = null) : void
      {
         CharUtils.setDirection(monkey,false);
         var dialog:Dialog = monkey.get(Dialog);
         dialog.sayById("come_on");
         if(Boolean(gestureMethod))
         {
            dialog.complete.addOnce(Command.create(showYouHow,gestureMethod,onComplete));
         }
         else if(Boolean(onComplete))
         {
            dialog.complete.addOnce(onComplete);
         }
      }
      
      private function showYouHow(dialogData:DialogData, gestureMethod:Function, onComplete:Function) : void
      {
         if(!onComplete)
         {
         }
         onComplete();
      }
   }
}

