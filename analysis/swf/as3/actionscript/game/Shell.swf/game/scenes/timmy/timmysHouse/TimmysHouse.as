package game.scenes.timmy.timmysHouse
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.OriginPoint;
   import game.components.entity.Sleep;
   import game.components.hit.Door;
   import game.components.hit.ValidHit;
   import game.components.motion.FollowTarget;
   import game.components.motion.Proximity;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Place;
   import game.data.animation.entity.character.PointItem;
   import game.data.animation.entity.character.Score;
   import game.data.scene.hit.MovingHitData;
   import game.scenes.mocktropica.cheeseInterior.systems.VariableTimelineSystem;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.timmy.TimmyScene;
   import game.scenes.timmy.timmysStreet.TimmysStreet;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.AnimationAction;
   import game.systems.actionChain.actions.AudioAction;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.GetItemAction;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.PanAction;
   import game.systems.actionChain.actions.RemoveItemAction;
   import game.systems.actionChain.actions.SetDirectionAction;
   import game.systems.actionChain.actions.SetSkinAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.actionChain.actions.TimelineAction;
   import game.systems.actionChain.actions.TriggerEventAction;
   import game.systems.actionChain.actions.WaitAction;
   import game.systems.motion.ProximitySystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class TimmysHouse extends TimmyScene
   {
      
      private var roomba:Entity;
      
      private var roombaPlat:Entity;
      
      private var cabinet:Entity;
      
      private var treats:Entity;
      
      private var shoes:Entity;
      
      private var closet:Entity;
      
      private var garbanzo:Entity;
      
      private var key:Entity;
      
      private var lazyBearCam:Entity;
      
      private var lazyBearOverlay:Entity;
      
      private var roombaText:Entity;
      
      private var totalclick:Entity;
      
      private var timmy:Entity;
      
      private var roombaTimer:TimedEvent;
      
      private const SAD_BEEP_SOUND:String = "effects/alert_01.mp3";
      
      private const HAPPY_BEEP_SOUND:String = "effects/points_ping_03c.mp3";
      
      private const VAC_SOUND:String = "effects/small_engine_01_loop.mp3";
      
      private const OPEN_BOT_SOUND:String = "effects/metal_impact_small_01.mp3";
      
      private const CUT_SOUND:String = "effects/scissor_cut_01.mp3";
      
      private const UNLOCK_SOUND:String = "effects/bathroom_unlocked_01.mp3";
      
      private const BREAK_SOUND:String = "effects/glass_break_03.mp3";
      
      private const DROP_SOUND:String = "effects/arrow_hit_dirt_01.mp3";
      
      private const SMASH_SOUND:String = "effects/wood_break_01.mp3";
      
      public function TimmysHouse()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/timmy/timmysHouse/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addBaseSystems() : void
      {
         addSystem(new TriggerHitSystem());
         addSystem(new ProximitySystem());
         super.addBaseSystems();
      }
      
      override public function loaded() : void
      {
         shellApi.eventTriggered.add(handleEventTriggered);
         super.loaded();
         setupCharacters();
         setupLazyBear();
         setupRoomba();
         setupCabinet();
         setupCloset();
         setupGarbanzo();
         setupFloor();
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "use_screwdriver")
         {
            moveToRoomba();
         }
         else if(event == "use_gardening_shears")
         {
            moveToCabinet();
         }
         else if(event == "use_office_key")
         {
            moveToCloset();
         }
         else if(event == "eat_key")
         {
            openLazyBear();
         }
         else if(event == "call_total")
         {
            useTreats();
         }
         else if(event == "use_camera" || event == "use_box" || event == "use_marker")
         {
            checkLazyBearParts(event);
         }
      }
      
      private function checkLazyBearParts(event:String) : void
      {
         if(shellApi.checkEvent("got_detective_log_page_2"))
         {
            if(shellApi.checkHasItem("camera") && shellApi.checkHasItem("box") && shellApi.checkHasItem("permanent_marker"))
            {
               positionForLazyBear();
            }
            else
            {
               Dialog(player.get(Dialog)).sayById("missing_pieces");
            }
         }
         else
         {
            partsComment(event);
         }
      }
      
      private function partsComment(event:String) : void
      {
         var dialog:Dialog = Dialog(player.get(Dialog));
         if(event == "use_camera")
         {
            dialog.sayById("cant_use_camera");
         }
         else if(event == "use_box")
         {
            dialog.sayById("cant_use_box");
         }
         else if(event == "use_marker")
         {
            dialog.sayById("cant_use_marker");
         }
      }
      
      private function positionForLazyBear() : void
      {
         var p:Point = EntityUtils.getPosition(lazyBearCam);
         p.y += 100;
         CharUtils.moveToTarget(player,p.x,p.y,false,placeLazyBear,new Point(60,100)).validCharStates = new <String>["stand"];
      }
      
      private function placeLazyBear(... param) : void
      {
         CharUtils.setState(player,"stand");
         var p:Point = EntityUtils.getPosition(lazyBearCam);
         p.y += 100;
         EntityUtils.position(player,p.x,p.y);
         CharUtils.stateDrivenOff(player);
         var falloffvac:ValidHit = new ValidHit("roombaPlat");
         falloffvac.inverse = true;
         player.add(falloffvac);
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new WaitAction(1.2));
         actions.addAction(new AnimationAction(player,Score)).noWait = true;
         actions.addAction(new WaitAction(0.2));
         actions.addAction(new AudioAction(lazyBearCam,"effects/metal_impact_small_01.mp3"));
         actions.addAction(new CallFunctionAction(enableLazyBear));
         actions.addAction(new CallFunctionAction(Command.create(showLazyBear,"box")));
         actions.addAction(new TriggerEventAction("placed_lazy_bear",true));
         actions.addAction(new WaitAction(0.5));
         actions.addAction(new AnimationAction(player,Score)).noWait = true;
         actions.addAction(new WaitAction(0.2));
         actions.addAction(new AudioAction(lazyBearCam,"effects/metal_impact_small_01.mp3"));
         actions.addAction(new CallFunctionAction(enableLazyBear));
         actions.addAction(new CallFunctionAction(Command.create(showLazyBear,"text")));
         actions.addAction(new TriggerEventAction("placed_lazy_bear",true));
         actions.addAction(new WaitAction(0.5));
         actions.addAction(new AnimationAction(player,Score)).noWait = true;
         actions.addAction(new WaitAction(0.2));
         actions.addAction(new AudioAction(lazyBearCam,"effects/metal_impact_small_01.mp3"));
         actions.addAction(new CallFunctionAction(enableLazyBear));
         actions.addAction(new CallFunctionAction(Command.create(showLazyBear,"camera")));
         actions.addAction(new TriggerEventAction("placed_lazy_bear",true));
         actions.addAction(new WaitAction(0.5));
         actions.addAction(new CallFunctionAction(Command.create(player.remove,ValidHit))).noWait = true;
         actions.addAction(new RemoveItemAction("box",null,false)).noWait = true;
         actions.addAction(new RemoveItemAction("camera",null,false)).noWait = true;
         actions.addAction(new RemoveItemAction("permanent_marker",null,false)).noWait = true;
         actions.execute(timmyPage5);
      }
      
      private function enableLazyBear() : void
      {
         Display(lazyBearCam.get(Display)).visible = true;
         InteractionCreator.addToEntity(lazyBearCam,["click"]);
         ToolTipCreator.addToEntity(lazyBearCam);
         var sceneInter:SceneInteraction = new SceneInteraction();
         sceneInter.offsetY = 70;
         sceneInter.reached.add(openLazyBear);
         lazyBearCam.add(sceneInter);
      }
      
      private function showLazyBear(frame:String) : void
      {
         var timeline:Timeline = lazyBearCam.get(Timeline);
         timeline.gotoAndStop(frame);
      }
      
      private function useTreats() : void
      {
         this.callTotalOver();
      }
      
      private function beginFollow(... p) : void
      {
         if(!shellApi.checkEvent("got_detective_log_page_2"))
         {
            Dialog(player.get(Dialog)).sayById("treats");
            timmyAtDoor();
         }
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(_total));
         this.removeEntity(totalclick);
      }
      
      private function timmyAtDoor(... p) : void
      {
         var door:Entity = getEntityById("doorTimmysStreet");
         var inter:SceneInteraction = door.get(SceneInteraction);
         inter.reached.removeAll();
         inter.reached.addOnce(timmyPage2);
      }
      
      private function timmyPage2(... p) : void
      {
         positionTotal(false);
         var falloffvac:ValidHit = new ValidHit("roombaPlat");
         falloffvac.inverse = true;
         player.add(falloffvac);
         SceneUtil.lockInput(this,true);
         OriginPoint(timmy.get(OriginPoint)).applyToSpatial(timmy.get(Spatial));
         var timmyPos:Point = EntityUtils.getPosition(timmy);
         var targ:Point = EntityUtils.getPosition(player);
         if(targ.x < timmyPos.x)
         {
            targ.x += 180;
         }
         else
         {
            targ.x -= 180;
         }
         targ.y = timmyPos.y;
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new CallFunctionAction(showTimmy));
         actions.addAction(new WaitAction(0.4));
         actions.addAction(new PanAction(timmy));
         actions.addAction(new MoveAction(timmy,targ,new Point(60,100)));
         actions.addAction(new TalkAction(timmy,"fast"));
         actions.addAction(new CallFunctionAction(Command.create(CharUtils.setDirection,player,false)));
         actions.addAction(new TalkAction(player,"sitting"));
         actions.addAction(new TalkAction(timmy,"slack"));
         actions.addAction(new TalkAction(player,"how"));
         actions.addAction(new TalkAction(timmy,"lazy"));
         actions.addAction(new TriggerEventAction("got_detective_log_page_2",true));
         actions.addAction(new WaitAction(0.8));
         actions.addAction(new CallFunctionAction(Command.create(showDetectivePage,2)));
         timmyPos.x += 120;
         actions.addAction(new WaitAction(0.6));
         actions.addAction(new CallFunctionAction(Command.create(Display(timmy.get(Display)).moveToBack)));
         actions.addAction(new MoveAction(timmy,timmyPos,new Point(40,100)));
         actions.addAction(new CallFunctionAction(hideTimmy));
         actions.addAction(new PanAction(player));
         actions.addAction(new TalkAction(player,"where"));
         actions.execute(restoreDoor);
      }
      
      private function restoreDoor(... p) : void
      {
         player.remove(ValidHit);
         var door:Entity = getEntityById("doorTimmysStreet");
         var inter:SceneInteraction = door.get(SceneInteraction);
         inter.reached.removeAll();
         inter.reached.add(openDoor);
      }
      
      private function openDoor(... p) : void
      {
         var door:Door = getEntityById("doorTimmysStreet").get(Door);
         AudioUtils.play(this,"effects/door_knob_turn_open_01.mp3");
         shellApi.loadScene(TimmysStreet,door.data.destinationSceneX,door.data.destinationSceneY,door.data.destinationSceneDirection);
      }
      
      private function timmyPage5(... pa) : void
      {
         positionTotal(false);
         OriginPoint(timmy.get(OriginPoint)).applyToSpatial(timmy.get(Spatial));
         var timmyPos:Point = EntityUtils.getPosition(timmy);
         var targ:Point = EntityUtils.getPosition(player);
         targ.x -= 180;
         targ.y = timmyPos.y;
         CharUtils.stateDrivenOn(player);
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new CallFunctionAction(showTimmy));
         actions.addAction(new WaitAction(0.4));
         actions.addAction(new PanAction(timmy));
         actions.addAction(new MoveAction(timmy,targ,new Point(60,100)));
         actions.addAction(new SetDirectionAction(player,false));
         actions.addAction(new TalkAction(timmy,"nice"));
         actions.addAction(new TalkAction(timmy,"lead"));
         actions.addAction(new TriggerEventAction("got_detective_log_page_5",true));
         actions.addAction(new WaitAction(0.8));
         actions.addAction(new CallFunctionAction(Command.create(showDetectivePage,5)));
         actions.addAction(new MoveAction(timmy,timmyPos));
         actions.addAction(new CallFunctionAction(hideTimmy));
         actions.addAction(new PanAction(player));
         actions.execute();
      }
      
      private function showTimmy(... p) : void
      {
         Display(timmy.get(Display)).visible = true;
         Display(timmy.get(Display)).moveToFront();
         ToolTipCreator.addToEntity(timmy);
         var targ:Point = new Point(OriginPoint(timmy.get(OriginPoint)).x,OriginPoint(timmy.get(OriginPoint)).y);
         EntityUtils.position(timmy,targ.x,targ.y);
      }
      
      private function hideTimmy(... p) : void
      {
         Display(timmy.get(Display)).visible = false;
         ToolTipCreator.removeFromEntity(timmy);
         EntityUtils.position(timmy,-200,OriginPoint(timmy.get(OriginPoint)).y);
      }
      
      private function openLazyBear(... p) : void
      {
         if(shellApi.checkEvent("key_eaten") && shellApi.checkEvent("mollys_onto_you"))
         {
            this.screenEffects.fadeToBlack(1.5,setupKeyEat);
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("record");
         }
      }
      
      private function setupLazyBear() : void
      {
         var clip:MovieClip = _hitContainer["lazyBearCam"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         lazyBearCam = EntityUtils.createMovingTimelineEntity(this,clip);
         setupBearOverlay();
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(lazyBearCam));
         if(shellApi.checkEvent("placed_lazy_bear"))
         {
            enableLazyBear();
            Timeline(lazyBearCam.get(Timeline)).gotoAndStop("camera");
         }
         else
         {
            Display(lazyBearCam.get(Display)).visible = false;
         }
         DisplayUtils.moveToTop(EntityUtils.getDisplayObject(lazyBearOverlay));
         Display(EntityUtils.getDisplay(lazyBearOverlay)).disableMouse();
         Display(lazyBearOverlay.get(Display)).visible = false;
         key = EntityUtils.createSpatialEntity(this,_hitContainer["key"]);
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(key));
         Display(key.get(Display)).visible = false;
      }
      
      private function setupBearOverlay() : void
      {
         this.addSystem(new VariableTimelineSystem());
         var clip:MovieClip = _hitContainer["lazyBearFrame"];
         clip.x = 0;
         clip.y = 0;
         clip.width = shellApi.viewportWidth;
         clip.height = shellApi.viewportHeight;
         overlayContainer.addChild(clip);
         if(PerformanceUtils.qualityLevel < 60)
         {
            super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         lazyBearOverlay = EntityUtils.createMovingTimelineEntity(this,clip,overlayContainer,true,26);
         lazyBearOverlay.add(new Sleep(false,true));
      }
      
      private function setupKeyEat(... p) : void
      {
         lazyBearOverlay.get(Display).visible = true;
         if(_total)
         {
            _total.get(Display).visible = false;
         }
         if(shellApi.checkEvent("key_eaten") && shellApi.checkEvent("mollys_onto_you"))
         {
            roombaRunning();
         }
         SceneUtil.setCameraTarget(this,key);
         key.get(Display).visible = true;
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(roomba));
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(key));
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(closet));
         roombaPlat.remove(Motion);
         var spatial:Spatial = roombaPlat.get(Spatial);
         EntityUtils.position(roombaPlat,1382,spatial.y);
         SceneUtil.lockInput(this,true);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.6,1,Command.create(this.screenEffects.fadeFromBlack,1.5,roombaEatKey)));
      }
      
      private function roombaEatKey(... p) : void
      {
         TweenUtils.entityTo(roombaPlat,Spatial,2.5,{
            "x":812,
            "onComplete":breakOnKey
         },"room",1.2);
      }
      
      private function breakOnKey(... p) : void
      {
         Timeline(roomba.get(Timeline)).gotoAndPlay("broken");
         roomba.remove(Audio);
         roombaPlat.remove(Audio);
         AudioUtils.playSoundFromEntity(roomba,"effects/glass_break_03.mp3",700,1);
         key.get(Display).visible = false;
         roombaSad();
         roombaTimer = SceneUtil.addTimedEvent(this,new TimedEvent(4,0,roombaSad));
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,Command.create(this.screenEffects.fadeToBlack,1,returnFromCam)));
         shellApi.completeEvent("watched_lazy_bear");
      }
      
      private function returnFromCam(... p) : void
      {
         if(_total)
         {
            _total.get(Display).visible = true;
         }
         SceneUtil.setCameraTarget(this,player);
         lazyBearOverlay.get(Display).visible = false;
         this.screenEffects.fadeFromBlack(1,returnToScene);
      }
      
      private function returnToScene() : void
      {
         SceneUtil.lockInput(this,false,false);
         CharUtils.stateDrivenOn(player);
         if(shellApi.checkEvent("key_eaten") && !shellApi.checkItemEvent("office_key"))
         {
            Dialog(player.get(Dialog)).sayById("key");
         }
         else
         {
            roombaRunning();
         }
      }
      
      private function roombaRunning(... p) : void
      {
         if(roombaTimer)
         {
            roombaTimer.stop();
         }
         AudioUtils.playSoundFromEntity(roomba,"effects/small_engine_01_loop.mp3",500,0.3,1.2,null,true);
         Timeline(roomba.get(Timeline)).gotoAndPlay("left");
         roombaPlat.add(new Motion());
      }
      
      private function setupCharacters() : void
      {
         var validHit:ValidHit = null;
         var timeline:Timeline = null;
         var tInter:Interaction = null;
         var sInter:SceneInteraction = null;
         var displayObject:MovieClip = null;
         _total = getEntityById("total");
         Display(_total.get(Display)).moveToFront();
         if(shellApi.checkEvent("chase_complete"))
         {
            Display(_total.get(Display)).visible = false;
         }
         else if(shellApi.checkEvent("total_following"))
         {
            validHit = new ValidHit("roombaPlat");
            validHit.inverse = true;
            _total.add(validHit);
            DisplayUtils.moveToTop(EntityUtils.getDisplayObject(_total));
         }
         else if(!shellApi.checkEvent("total_following") && !(shellApi.checkEvent("freed_rollo") && !shellApi.checkEvent("freed_total")))
         {
            ToolTipCreator.addToEntity(_total);
            shellApi.completeEvent("total_in_house");
            Display(_total.get(Display)).visible = true;
            this.totalReset();
            if(!shellApi.checkItemEvent("crispy_rice_treats"))
            {
               timeline = _total.get(Timeline);
               timeline.gotoAndPlay("look_up");
            }
            tInter = _total.get(Interaction);
            sInter = new SceneInteraction();
            sInter.reached.add(totalComment);
            displayObject = Display(_total.get(Display)).displayObject as MovieClip;
            displayObject.mouseChildren = true;
            displayObject.mouseEnabled = true;
            _total.add(sInter);
         }
         else
         {
            Display(_total.get(Display)).visible = false;
         }
         timmy = getEntityById("timmy");
         timmy.add(new OriginPoint(timmy.get(Spatial).x,timmy.get(Spatial).y));
         Display(timmy.get(Display)).visible = false;
         timmy.get(Spatial).x = -200;
         var display:Display = timmy.get(Display);
         display.displayObject["shorts"].alpha = 0;
         display.displayObject["shirt_garbage"].alpha = 0;
         display.displayObject["head_garbage"].alpha = 0;
         ToolTipCreator.removeFromEntity(timmy);
         var phone:Entity = getEntityById("phoneInteraction");
         var inter:SceneInteraction = phone.get(SceneInteraction);
         inter.reached.add(noPhone);
      }
      
      private function noPhone(... p) : void
      {
         Dialog(player.get(Dialog)).sayById("phone");
      }
      
      private function totalComment(... p) : void
      {
         if(shellApi.checkEvent("total_following"))
         {
            Dialog(player.get(Dialog)).sayById("treats");
         }
         else if(shellApi.checkItemEvent("crispy_rice_treats"))
         {
            Dialog(player.get(Dialog)).sayById("total2");
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("total");
         }
      }
      
      private function setupRoomba() : void
      {
         this.addSystem(new VariableTimelineSystem());
         roombaPlat = getEntityById("roombaPlat");
         Display(roombaPlat.get(Display)).disableMouse();
         Display(roombaPlat.get(Display)).visible = false;
         var clip:MovieClip = _hitContainer["roomba"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         roomba = EntityUtils.createMovingTimelineEntity(this,clip,null,true,26);
         Timeline(roomba.get(Timeline)).gotoAndPlay("left");
         roomba.add(new FollowTarget(roombaPlat.get(Spatial)));
         var moving:MovingHitData = roombaPlat.get(MovingHitData);
         moving.reachedPoint.add(flip);
         flip();
         var inter:Interaction = InteractionCreator.addToEntity(roomba,["click"]);
         ToolTipCreator.addToEntity(roomba);
         inter.click.add(roombaComment);
         if(shellApi.checkEvent("key_eaten") && shellApi.checkEvent("mollys_onto_you") && !shellApi.checkItemEvent("office_key"))
         {
            roombaPlat.remove(Motion);
            roombaPlat.get(Spatial).x = roombaPlat.get(Spatial).x + 160;
            roombaTimer = SceneUtil.addTimedEvent(this,new TimedEvent(4,0,roombaSad));
            Timeline(roomba.get(Timeline)).gotoAndPlay("broken");
         }
         else
         {
            AudioUtils.playSoundFromEntity(roomba,"effects/small_engine_01_loop.mp3",500,0.3,1.2,null,true);
         }
         roomba.add(new Sleep(false,true));
         roombaPlat.add(new Sleep(false,true));
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(roomba));
      }
      
      private function roombaSad(... p) : void
      {
         AudioUtils.playSoundFromEntity(roomba,"effects/alert_01.mp3",700,0.3,1.2);
      }
      
      private function moveToRoomba() : void
      {
         var room:Point = null;
         if(!shellApi.checkItemEvent("office_key"))
         {
            room = EntityUtils.getPosition(roomba);
            CharUtils.moveToTarget(player,room.x,room.y,false,prepOpenRoomba,new Point(60,100)).validCharStates = new <String>["stand"];
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("screwdriver");
         }
      }
      
      private function prepOpenRoomba(... p) : void
      {
         var onLeft:Boolean = Spatial(roomba.get(Spatial)).x > Spatial(player.get(Spatial)).x ? true : false;
         CharUtils.setDirection(player,onLeft);
         super.positionTotal(onLeft,openRoomba);
      }
      
      private function openRoomba(... p) : void
      {
         var actions:ActionChain = null;
         CharUtils.setState(player,"stand");
         var dial:Dialog = Dialog(player.get(Dialog));
         if(shellApi.checkEvent("watched_lazy_bear"))
         {
            if(roombaTimer)
            {
               roombaTimer.stop();
            }
            if(shellApi.checkEvent("key_eaten") && shellApi.checkEvent("mollys_onto_you"))
            {
               actions = new ActionChain(this);
               actions.lockInput = true;
               actions.addAction(new SetSkinAction(player,"item","tf_screwdriver",false,true));
               actions.addAction(new AnimationAction(player,Place));
               actions.addAction(new AudioAction(roomba,"effects/metal_impact_small_01.mp3",700,0.6,1.2));
               actions.addAction(new GetItemAction("office_key"));
               actions.addAction(new WaitAction(0.4));
               actions.addAction(new AudioAction(roomba,"effects/points_ping_03c.mp3",700,0.3,1.2));
               actions.addAction(new CallFunctionAction(roombaRunning));
               actions.addAction(new CallFunctionAction(Command.create(roombaPlat.add,new Motion())));
               actions.addAction(new WaitAction(0.6));
               actions.addAction(new SetSkinAction(player,"item","empty",true,true));
               actions.execute();
            }
            else
            {
               dial.sayById("screwdriver");
            }
         }
         else
         {
            dial.sayById("screwdriver2");
         }
      }
      
      private function roombaComment(... p) : void
      {
         var dial:Dialog = Dialog(player.get(Dialog));
         if(shellApi.checkEvent("key_eaten") && shellApi.checkEvent("mollys_onto_you") && !shellApi.checkItemEvent("office_key"))
         {
            if(shellApi.checkEvent("watched_lazy_bear"))
            {
               dial.sayById("key_inside");
            }
            else
            {
               dial.sayById("roomba_broken");
            }
         }
         else
         {
            dial.sayById("amazing");
         }
      }
      
      private function flip(... p) : void
      {
         var displ:Display = roomba.get(Display);
         var spat:Spatial = roomba.get(Spatial);
         var motion:Motion = roombaPlat.get(Motion);
         spat.scaleX *= -1;
         if(spat.scaleX > 0)
         {
            Timeline(roomba.get(Timeline)).gotoAndPlay("right");
         }
         else
         {
            Timeline(roomba.get(Timeline)).gotoAndPlay("left");
         }
      }
      
      private function setupCabinet() : void
      {
         var sceneInter:SceneInteraction = null;
         var clip:MovieClip = _hitContainer["cabinet"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         cabinet = EntityUtils.createMovingTimelineEntity(this,clip,null,true);
         if(!shellApi.checkItemEvent("crispy_rice_treats") && !shellApi.checkEvent("unlocked_cabinet"))
         {
            treats = EntityUtils.createSpatialEntity(this,_hitContainer["treats"]);
            InteractionCreator.addToEntity(cabinet,["click"]);
            sceneInter = new SceneInteraction();
            sceneInter.offsetY = 60;
            sceneInter.reached.add(lockComment);
            sceneInter.ignorePlatformTarget = false;
            cabinet.add(sceneInter);
            ToolTipCreator.addToEntity(cabinet);
            Display(treats.get(Display)).visible = false;
         }
         else if(shellApi.checkEvent("unlocked_cabinet") && !shellApi.checkItemEvent("crispy_rice_treats"))
         {
            treats = EntityUtils.createSpatialEntity(this,_hitContainer["treats"]);
            Display(treats.get(Display)).visible = true;
            Timeline(cabinet.get(Timeline)).gotoAndStop("opened");
            Display(cabinet.get(Display)).disableMouse();
            enableTreatsItem();
            timmyAtDoor();
         }
         else
         {
            if(shellApi.checkItemEvent("crispy_rice_treats") && !shellApi.checkEvent("got_detective_log_page_2"))
            {
               timmyAtDoor();
            }
            Timeline(cabinet.get(Timeline)).gotoAndStop("opened");
            _hitContainer.removeChild(_hitContainer["treats"]);
            Display(cabinet.get(Display)).disableMouse();
         }
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(cabinet));
         if(treats)
         {
            DisplayUtils.moveToBack(EntityUtils.getDisplayObject(treats));
         }
      }
      
      private function lockComment(... p) : void
      {
         Dialog(player.get(Dialog)).sayById("locked");
      }
      
      private function moveToCabinet() : void
      {
         var CAB:Point = null;
         if(!shellApi.checkItemEvent("crispy_rice_treats"))
         {
            CAB = EntityUtils.getPosition(cabinet);
            CAB.x += 30;
            CAB.y -= 20;
            CharUtils.moveToTarget(player,CAB.x,CAB.y,false,openCabinet,new Point(60,60)).validCharStates = new <String>["stand"];
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("shears");
         }
      }
      
      private function checkIslandBlock(... args) : void
      {
         CharUtils.setState(player,"stand");
         openCabinet();
      }
      
      private function openCabinet(... p) : void
      {
         CharUtils.setState(player,"stand");
         showTreats();
         SceneUtil.lockInput(this,true,true);
         var CAB:Point = EntityUtils.getPosition(cabinet);
         CAB.x += 30;
         CAB.y += 30;
         CharUtils.stateDrivenOff(player);
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.lockPosition = true;
         actions.addAction(new WaitAction(0.6));
         actions.addAction(new CallFunctionAction(Command.create(EntityUtils.position,player,CAB.x,CAB.y)));
         actions.addAction(new WaitAction(0.6));
         actions.addAction(new SetSkinAction(player,"item","tf_shears",false));
         actions.addAction(new CallFunctionAction(Command.create(CharUtils.setDirection,player,false)));
         actions.addAction(new AnimationAction(player,PointItem,"pointing",0,false));
         actions.addAction(new TimelineAction(SkinUtils.getSkinPartEntity(player,"item"),"chop","cut",false));
         actions.addAction(new AudioAction(roomba,"effects/scissor_cut_01.mp3",0,0,1.2));
         actions.addAction(new TimelineAction(cabinet,"open"));
         actions.addAction(new WaitAction(1));
         actions.addAction(new SetSkinAction(player,"item","empty",true));
         actions.addAction(new TriggerEventAction("unlocked_cabinet",true));
         actions.addAction(new TalkAction(player,"treats_found"));
         actions.addAction(new CallFunctionAction(getTreats));
         actions.addAction(new TimelineAction(_total,"dance")).noWait = true;
         actions.addAction(new WaitAction(1));
         actions.addAction(new TimelineAction(_total,"stand")).noWait = true;
         actions.addAction(new CallFunctionAction(autoTreatTotal));
         actions.execute();
      }
      
      private function autoTreatTotal() : void
      {
         cabinet.remove(Interaction);
         cabinet.remove(SceneInteraction);
         ToolTipCreator.removeFromEntity(cabinet);
         ToolTipCreator.removeFromEntity(_total);
         _total.remove(SceneInteraction);
         SkinUtils.setSkinPart(player,"item","crispy_rice_treats",true,callTotal);
      }
      
      private function callTotal(... p) : void
      {
         this.callTotalOver();
         SceneUtil.delay(this,2,beginFollow);
      }
      
      private function showTreats() : void
      {
         Display(treats.get(Display)).visible = true;
      }
      
      private function enableTreatsItem() : void
      {
         CharUtils.stateDrivenOn(player);
         cabinet.remove(Interaction);
         cabinet.remove(SceneInteraction);
         ToolTipCreator.removeFromEntity(cabinet);
         var inter:Interaction = InteractionCreator.addToEntity(treats,["click"]);
         var sceneInter:SceneInteraction = new SceneInteraction();
         sceneInter.minTargetDelta = new Point(30,50);
         treats.add(sceneInter);
         ToolTipCreator.addToEntity(treats);
         var prox:Proximity = new Proximity(140,player.get(Spatial));
         prox.entered.addOnce(getTreats);
         treats.add(prox);
      }
      
      private function getTreats(... p) : void
      {
         if(treats)
         {
            removeEntity(treats,true);
         }
         shellApi.getItem("crispy_rice_treats",null,true);
      }
      
      private function setupCloset() : void
      {
         var sceneInter:SceneInteraction = null;
         var clip:MovieClip = _hitContainer["closet"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         closet = EntityUtils.createMovingTimelineEntity(this,clip,null,true);
         if(!shellApi.checkItemEvent("shoes") && !shellApi.checkEvent("opened_office"))
         {
            shoes = EntityUtils.createSpatialEntity(this,_hitContainer["shoes"]);
            Display(shoes.get(Display)).visible = false;
            InteractionCreator.addToEntity(closet,["click"]);
            sceneInter = new SceneInteraction();
            sceneInter.offsetY = 50;
            sceneInter.reached.add(lockComment2);
            closet.add(sceneInter);
            ToolTipCreator.addToEntity(closet);
         }
         else if(shellApi.checkEvent("opened_office") && !shellApi.checkItemEvent("shoes"))
         {
            shoes = EntityUtils.createSpatialEntity(this,_hitContainer["shoes"]);
            Timeline(closet.get(Timeline)).gotoAndStop("opened");
            Display(closet.get(Display)).disableMouse();
            enableShoesItem();
         }
         else
         {
            Timeline(closet.get(Timeline)).gotoAndStop("opened");
            _hitContainer.removeChild(_hitContainer["shoes"]);
            Display(closet.get(Display)).disableMouse();
         }
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(closet));
         if(shoes)
         {
            DisplayUtils.moveToBack(EntityUtils.getDisplayObject(shoes));
         }
      }
      
      private function lockComment2(... p) : void
      {
         Dialog(player.get(Dialog)).sayById("locked2");
      }
      
      private function moveToCloset() : void
      {
         var clos:Point = null;
         var falloffvac:ValidHit = null;
         if(!shellApi.checkItemEvent("shoes"))
         {
            clos = EntityUtils.getPosition(closet);
            clos.y -= 20;
            clos.x -= 20;
            CharUtils.moveToTarget(player,clos.x,clos.y,false,prepOpenCloset,new Point(60,100)).validCharStates = new <String>["stand"];
            falloffvac = new ValidHit("roombaPlat");
            falloffvac.inverse = true;
            player.add(falloffvac);
         }
      }
      
      private function prepOpenCloset(... p) : void
      {
         positionTotal(true,openCloset);
      }
      
      private function openCloset(... p) : void
      {
         CharUtils.setState(player,"stand");
         showShoes();
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new CallFunctionAction(Command.create(EntityUtils.position,player,1720,742)));
         actions.addAction(new WaitAction(0.25));
         actions.addAction(new SetDirectionAction(player,true));
         actions.addAction(new WaitAction(0.25));
         actions.addAction(new RemoveItemAction("office_key","closet")).noWait = true;
         actions.addAction(new AnimationAction(player,PointItem));
         actions.addAction(new AudioAction(closet,"effects/bathroom_unlocked_01.mp3",700,0.6,1.2));
         actions.addAction(new TimelineAction(closet,"open")).noWait = true;
         actions.addAction(new WaitAction(1));
         actions.addAction(new TriggerEventAction("opened_office",true));
         actions.addAction(new TalkAction(player,"shoes_found"));
         actions.addAction(new CallFunctionAction(getShoes));
         actions.addAction(new CallFunctionAction(Command.create(player.remove,ValidHit)));
         actions.execute();
      }
      
      private function showShoes() : void
      {
         Display(shoes.get(Display)).moveToBack();
         Display(shoes.get(Display)).visible = true;
      }
      
      private function enableShoesItem() : void
      {
         Display(shoes.get(Display)).visible = true;
         closet.remove(Interaction);
         closet.remove(SceneInteraction);
         ToolTipCreator.removeFromEntity(closet);
         var inter:Interaction = InteractionCreator.addToEntity(shoes,["click"]);
         var sceneInter:SceneInteraction = new SceneInteraction();
         shoes.add(sceneInter);
         ToolTipCreator.addToEntity(shoes);
         var prox:Proximity = new Proximity(140,player.get(Spatial));
         prox.entered.addOnce(getShoes);
         shoes.add(prox);
      }
      
      private function getShoes(... p) : void
      {
         removeEntity(shoes,true);
         shellApi.getItem("shoes",null,true);
      }
      
      private function setupGarbanzo() : void
      {
         var inter:Interaction = null;
         var sceneInter:SceneInteraction = null;
         var clip:MovieClip = _hitContainer["garbanzo"];
         if(PerformanceUtils.qualityLevel < 60)
         {
            super.convertContainer(clip,PerformanceUtils.defaultBitmapQuality + 1);
         }
         garbanzo = EntityUtils.createMovingTimelineEntity(this,clip,null,true);
         if(!shellApi.checkEvent("garbanzo_dropped"))
         {
            inter = InteractionCreator.addToEntity(garbanzo,["click"]);
            sceneInter = new SceneInteraction();
            sceneInter.offsetY += 120;
            garbanzo.add(sceneInter);
            ToolTipCreator.addToEntity(garbanzo);
            sceneInter.reached.add(reachedGarbanzo);
         }
         else
         {
            Timeline(garbanzo.get(Timeline)).gotoAndStop("gone");
            garbanzo.remove(SceneInteraction);
         }
         DisplayUtils.moveToBack(EntityUtils.getDisplayObject(garbanzo));
      }
      
      private function reachedGarbanzo(... p) : void
      {
         SceneInteraction(garbanzo.get(SceneInteraction)).reached.remove(reachedGarbanzo);
         dropGarbanzo();
      }
      
      private function openGarbanzoDoor(... p) : void
      {
         var door:Door = getEntityById("doorTimmysStreet").get(Door);
         shellApi.loadScene(TimmysStreet,door.data.destinationSceneX - 200,door.data.destinationSceneY - 450,door.data.destinationSceneDirection);
      }
      
      private function dropGarbanzo(... p) : void
      {
         CharUtils.setAnim(player,Score);
         var garb:Spatial = garbanzo.get(Spatial);
         SceneUtil.lockInput(this,true);
         var tl:Timeline = Timeline(garbanzo.get(Timeline));
         AudioUtils.play(this,"effects/arrow_hit_dirt_01.mp3",1.2);
         tl.gotoAndPlay("fall");
         tl.handleLabel("gone",whoopsDelay);
         ToolTipCreator.removeFromEntity(garbanzo);
      }
      
      private function whoopsDelay(... p) : void
      {
         AudioUtils.play(this,"effects/wood_break_01.mp3",1);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,whoops));
      }
      
      private function whoops(... p) : void
      {
         shellApi.completeEvent("garbanzo_dropped");
         Dialog(player.get(Dialog)).sayById("whoops");
         SceneUtil.lockInput(this,false);
         garbanzo.remove(SceneInteraction);
      }
      
      private function setupFloor() : void
      {
         addTriggerHit(getEntityById("floor_carpet"),layerAboveTotal);
         addTriggerHit(getEntityById("floor"),layerAboveTotal);
         addTriggerHit(getEntityById("roombaPlat"),layerUnderTotal);
         addTriggerHit(getEntityById("counter"),layerUnderTotal);
         addTriggerHit(getEntityById("carpet"),layerUnderTotal);
      }
      
      private function addTriggerHit(hitEntity:Entity, handler:Function) : void
      {
         var triggerHit:TriggerHit = new TriggerHit(null,new <String>["player"]);
         triggerHit.triggered = new Signal();
         triggerHit.offTriggered = new Signal();
         triggerHit.triggered.add(handler);
         hitEntity.add(triggerHit);
      }
      
      private function layerAboveTotal() : void
      {
         DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_total.get(Display)).displayObject,true);
      }
      
      private function layerUnderTotal() : void
      {
         DisplayUtils.moveToOverUnder(Display(player.get(Display)).displayObject,Display(_total.get(Display)).displayObject,false);
      }
      
      override protected function totalFollow() : void
      {
         ToolTipCreator.removeFromEntity(_total);
         _total.remove(SceneInteraction);
         var displayObject:MovieClip = Display(_total.get(Display)).displayObject as MovieClip;
         displayObject.mouseChildren = false;
         displayObject.mouseEnabled = false;
         super.totalFollow();
      }
   }
}

