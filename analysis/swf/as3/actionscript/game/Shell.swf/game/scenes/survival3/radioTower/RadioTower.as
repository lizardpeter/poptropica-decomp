package game.scenes.survival3.radioTower
{
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Linear;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Camera;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import fl.transitions.Tween;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.HitTest;
   import game.components.hit.Item;
   import game.components.hit.Platform;
   import game.components.hit.SeeSaw;
   import game.components.hit.Zone;
   import game.components.motion.Edge;
   import game.components.motion.Mass;
   import game.components.motion.PulleyConnecter;
   import game.components.motion.PulleyObject;
   import game.components.motion.PulleyRope;
   import game.components.motion.ShakeMotion;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Dizzy;
   import game.data.animation.entity.character.Knock;
   import game.data.animation.entity.character.Place;
   import game.data.animation.entity.character.Pull;
   import game.data.animation.entity.character.Push;
   import game.data.animation.entity.character.Stand;
   import game.scene.template.ItemGroup;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.survival3.Survival3Events;
   import game.scenes.survival3.ending.Ending;
   import game.scenes.survival3.shared.Survival3Scene;
   import game.scenes.survival3.shared.components.ClimbingZoom;
   import game.scenes.survival3.shared.components.MotionDetection;
   import game.scenes.survival3.shared.components.RadioSignal;
   import game.scenes.survival3.shared.systems.ClimbingZoomSystem;
   import game.scenes.survival3.shared.systems.MotionDetectionSystem;
   import game.systems.hit.HitTestSystem;
   import game.systems.hit.SeeSawSystem;
   import game.systems.motion.PulleySystem;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class RadioTower extends Survival3Scene
   {
      
      public var survival:Survival3Events;
      
      private const RADIO_STATIC:String = "sos_signal_01_loop.mp3";
      
      private const RADIO_CHATTER:String = "police_radio_chatter_01.mp3";
      
      private var seeSaw:SeeSaw;
      
      private const BREAK_DELAY:Number = 0.5;
      
      private const SHAKE_VELOCITY:Number = 2;
      
      private const ROTATE_VELOCITY:Number = 15;
      
      private const USE_DISTANCE:Number = 500;
      
      private var radio:Entity;
      
      private var _usingScrewDriver:Boolean = false;
      
      private var _originalQualityLevel:Number;
      
      private const STAIR_GEARS:String = "gears_heavy_01_loop.mp3";
      
      public function RadioTower()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival3/radioTower/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override protected function addGroups() : void
      {
         var interactive:MovieClip = null;
         _originalQualityLevel = PerformanceUtils.qualityLevel;
         if(PerformanceUtils.qualityLevel <= 40)
         {
            PerformanceUtils.qualityLevel = 0;
            super.sceneData.cameraLimits.left = 200;
            super.sceneData.cameraLimits.right = 2950;
            super.sceneData.cameraLimits.top = 400;
            interactive = super.getAsset("interactive.swf");
            interactive["door1"].x = 2990;
            interactive["door1"].y = 5794;
         }
         super.addGroups();
      }
      
      override public function loaded() : void
      {
         var introPopup:DialogPicturePopup = null;
         super.loaded();
         survival = events as Survival3Events;
         shellApi.eventTriggered.add(onEventTriggered);
         setUpPulley();
         setUpTiltFloors();
         setUpDropStep();
         setUpFallZone();
         setUpBreakAwayLadders();
         setUpBranches();
         setUpSoundScape();
         removePickedUpItems();
         var camera:Entity = getEntityById("camera");
         player.add(new ClimbingZoom(camera.get(Camera),1,0.5,0.75));
         addSystem(new ClimbingZoomSystem());
         if(!shellApi.checkEvent("started_quest"))
         {
            introPopup = new DialogPicturePopup(overlayContainer);
            introPopup.updateText("you\'ve found an old radio antenna. now find a way to call for help!","start");
            introPopup.configData("survival3_intro_popup.swf","scenes/survival3/shared/popups/");
            addChildGroup(introPopup);
            shellApi.completeEvent("started_quest");
         }
         radio = EntityUtils.createSpatialEntity(this,bitmapToSprite(_hitContainer["radio"],true,true));
         Display(radio.get(Display)).alpha = 0;
         radio.add(new SceneInteraction()).add(new Id("radio"));
         InteractionCreator.addToEntity(radio,["click"],_hitContainer["radio"]);
         RadioSignal(player.get(RadioSignal)).groundLevel = RadioSignal(player.get(RadioSignal)).groundLevel + 5000;
         RadioSignal(player.get(RadioSignal)).maxSignalHeight = RadioSignal(player.get(RadioSignal)).maxSignalHeight + 5000;
         PerformanceUtils.qualityLevel = _originalQualityLevel;
      }
      
      private function setUpSoundScape() : void
      {
         var clip:MovieClip = new MovieClip();
         clip.x = 1900;
         clip.y = 0;
         var upperSoundScape:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         var range:AudioRange = new AudioRange(6000,0,1,Quad.easeIn);
         upperSoundScape.add(new Audio()).add(range).remove(Sleep);
         Audio(upperSoundScape.get(Audio)).play("ambient/winter_wind_01_loop.mp3",true,"position",20);
         clip = new MovieClip();
         clip.x = 1900;
         clip.y = 6000;
         var lowerSoundScape:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         lowerSoundScape.add(new Audio()).add(range).remove(Sleep);
         Audio(lowerSoundScape.get(Audio)).play("ambient/forest_ambiance_01_loop.mp3",true,"position",2);
      }
      
      private function removePickedUpItems() : void
      {
         var hat:Entity = null;
         var tree:DisplayObjectContainer = null;
         if(shellApi.checkHasItem("wire") || shellApi.checkItemUsedUp("wire"))
         {
            removeEntity(getEntityById("wire"));
         }
         if(shellApi.checkHasItem("hardHat"))
         {
            removeEntity(getEntityById("hardHat"));
         }
         else
         {
            hat = getEntityById("hardHat");
            hat.remove(Item);
            tree = EntityUtils.getDisplayObject(getEntityById("treeFront"));
            DisplayUtils.moveToOverUnder(hat.get(Display).displayObject,tree,false);
            SceneInteraction(hat.get(SceneInteraction)).reached.add(commentOnHat);
         }
         if(shellApi.checkHasItem("batteryNote"))
         {
            removeEntity(getEntityById("batteryNote"));
         }
         else
         {
            Display(getEntityById("batteryNote").get(Display)).moveToBack();
         }
      }
      
      private function commentOnHat(... args) : void
      {
         Dialog(player.get(Dialog)).sayById("get_hat");
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         trace(event);
         if(event == "use_screwdriver")
         {
            useScrewDriver();
         }
         if(event == "use_saw")
         {
            Dialog(player.get(Dialog)).sayById("no_use");
         }
         if(event == "radio")
         {
            useRadio();
         }
      }
      
      private function returnToPlayer(... args) : void
      {
         Motion(player.get(Motion)).pause = false;
         CharUtils.setState(player,"land");
         FSMControl(player.get(FSMControl)).active = true;
         SceneUtil.setCameraTarget(this,player);
         SceneUtil.lockInput(this,false);
         CharUtils.lockControls(player,false,false);
      }
      
      private function lockControl(... args) : void
      {
         Spatial(player.get(Spatial)).rotation = 0;
         CharUtils.lockControls(player,true,true);
         SceneUtil.lockInput(this,true);
      }
      
      private function useRadio() : void
      {
         var wrongRadio:Dialog = null;
         if(super.signal.hasGoodSignal)
         {
            moveIntoPosition();
         }
         else
         {
            wrongRadio = player.get(Dialog);
            wrongRadio.sayById("radio_wrong");
         }
      }
      
      private function moveIntoPosition() : void
      {
         var interaction:SceneInteraction = radio.get(SceneInteraction);
         interaction.activated = true;
         interaction.reached.addOnce(placeRadio);
         interaction.offsetX = -75;
         interaction.autoSwitchOffsets = false;
         "stand";
         interaction.validCharStates = new <String>["stand"];
      }
      
      private function placeRadio(... args) : void
      {
         lockControl();
         CharUtils.setDirection(player,true);
         CharUtils.setAnim(player,Place);
         Timeline(player.get(Timeline)).handleLabel("trigger",setUpRadio);
         Timeline(player.get(Timeline)).handleLabel("ending",talkToRadio);
      }
      
      private function setUpRadio() : void
      {
         Display(radio.get(Display)).alpha = 1;
         radio.add(new Id("radio")).add(new SceneInteraction());
         CharUtils.assignDialog(radio,this,"radio");
         AudioUtils.play(this,"effects/" + "sos_signal_01_loop.mp3",0.25,true);
      }
      
      private function talkToRadio() : void
      {
         var dialog:Dialog = null;
         if(!this.shellApi.checkItemEvent("medal_survival3"))
         {
            CharUtils.setAnim(player,Stand);
            removeSystem(getSystem(ClimbingZoomSystem));
            Camera(getEntityById("camera").get(Camera)).scaleTarget = 1;
            dialog = player.get(Dialog);
            dialog.sayById("mayday");
            dialog.complete.addOnce(waitForResponse);
         }
         else
         {
            returnToPlayer();
         }
      }
      
      private function waitForResponse(... args) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,radioResponds));
      }
      
      private function radioResponds() : void
      {
         AudioUtils.play(this,"effects/" + "police_radio_chatter_01.mp3");
         var dialog:Dialog = getEntityById("radio").get(Dialog);
         dialog.sayById("read");
         dialog.complete.addOnce(talkToRadio2);
      }
      
      private function talkToRadio2(... args) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("thanks");
         dialog.complete.addOnce(radioResponds2);
      }
      
      private function radioResponds2(... args) : void
      {
         var dialog:Dialog = getEntityById("radio").get(Dialog);
         dialog.sayById("mvb");
         dialog.complete.addOnce(talkToRadio3);
      }
      
      private function talkToRadio3(... args) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("mvb");
         dialog.complete.addOnce(getMedal);
      }
      
      private function getMedal(... args) : void
      {
         super.shellApi.getItem("medal_survival3");
         ItemGroup(super.getGroupById("itemGroup")).showItem("medal_survival3","",null,loadCutScene);
      }
      
      private function loadCutScene(... args) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(shellApi.loadScene,Ending)));
      }
      
      private function setUpBranches() : void
      {
         var i:Number = NaN;
         var clip:MovieClip = null;
         var bounceEntity:Entity = null;
         var entity:Entity = null;
         addSystem(new TriggerHitSystem());
         for(i = 0; i <= 2; )
         {
            clip = _hitContainer["branch" + i];
            BitmapUtils.convertContainer(clip,bitmapQuailty);
            bounceEntity = super.getEntityById("bounce" + i);
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id(clip.name));
            TimelineUtils.convertClip(clip,this,entity,null,false);
            bounceEntity.add(new TriggerHit(entity.get(Timeline)));
            i++;
         }
      }
      
      private function setUpBreakAwayLadders() : void
      {
         var i:int = 0;
         var clip:MovieClip = null;
         var plat:Entity = null;
         var ladder:Entity = null;
         var shake:ShakeMotion = null;
         var hitTest:HitTest = null;
         addSystem(new HitTestSystem());
         addSystem(new ShakeMotionSystem());
         for(i = 1; i <= 2; )
         {
            clip = _hitContainer["breakawayLadder" + i];
            plat = getEntityById("breakLadder" + i);
            if(shellApi.checkEvent("broke_ladder_" + i))
            {
               removeEntity(plat);
            }
            else
            {
               ladder = EntityUtils.createSpatialEntity(this,bitmapToSprite(clip,false,true));
               DisplayUtils.moveToOverUnder(EntityUtils.getDisplayObject(ladder),clip);
               shake = new ShakeMotion(new RectangleZone(-1,-1,1,1));
               shake.active = false;
               ladder.add(new Id(clip.name)).add(shake).add(new SpatialAddition());
               hitTest = new HitTest();
               hitTest.onEnter.add(Command.create(hitLadder,ladder,i));
               plat.add(hitTest);
            }
            _hitContainer.removeChild(clip);
            i++;
         }
      }
      
      private function hitLadder(ladderHit:Entity, hit:String, ladder:Entity, ladderNumber:int) : void
      {
         if(shellApi.checkEvent("broke_ladder_" + ladderNumber))
         {
            return;
         }
         lockControl();
         ShakeMotion(ladder.get(ShakeMotion)).active = true;
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,Command.create(breakLadder,ladderHit,ladder,ladderNumber)));
      }
      
      private function breakLadder(ladderHit:Entity, ladder:Entity, ladderNumber:int) : void
      {
         if(shellApi.checkEvent("broke_ladder_" + ladderNumber))
         {
            return;
         }
         AudioUtils.play(this,"effects/metal_impact_21.mp3");
         removeEntity(ladderHit);
         shellApi.completeEvent("broke_ladder_" + ladderNumber);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,returnToPlayer));
         var ladderSpatial:Spatial = ladder.get(Spatial);
         TweenUtils.entityTo(ladder,Spatial,1.5,{
            "y":ladderSpatial.y + 1000,
            "rotation":45,
            "ease":Linear.easeIn,
            "onComplete":Command.create(super.removeEntity,ladder)
         });
      }
      
      private function setUpTiltFloors() : void
      {
         var i:int = 0;
         var displayEntity:Entity = null;
         var display:Display = null;
         var seesaw:Entity = null;
         var motionDetection:MotionDetection = null;
         var wave:WaveMotion = null;
         var edge:Edge = null;
         addSystem(new SeeSawSystem(),10);
         addSystem(new WaveMotionSystem());
         addSystem(new MotionDetectionSystem());
         for(i = 1; i <= 2; )
         {
            displayEntity = getEntityById("tiltFloor" + i);
            display = displayEntity.get(Display);
            display.swapDisplayObject(bitmapToSprite(display.displayObject));
            display.disableMouse();
            seesaw = getEntityById("seesaw" + i);
            setUpBrackets(i);
            if(shellApi.checkEvent("seesaw_" + i + "_loose"))
            {
               seesaw.add(new SeeSaw(20,20,-20,20,displayEntity));
            }
            motionDetection = new MotionDetection();
            motionDetection.detected.add(Command.create(stressBracket,displayEntity));
            wave = new WaveMotion();
            wave.data.push(new WaveMotionData("y",0,0.5));
            edge = new Edge();
            edge.unscaled = display.displayObject.getBounds(display.displayObject);
            seesaw.add(motionDetection).add(edge);
            displayEntity.add(wave).add(new SpatialAddition());
            i++;
         }
      }
      
      private function setUpBrackets(tiltingFloorNumber:int) : void
      {
         var i:int = 0;
         var bracketNumber:int = 0;
         var clip:MovieClip = null;
         var bracket:Entity = null;
         var interaction:SceneInteraction = null;
         var screw:Entity = null;
         var data:WaveMotionData = null;
         var wave:WaveMotion = null;
         for(i = 1; i <= 2; )
         {
            bracketNumber = (tiltingFloorNumber - 1) * 2 + i;
            clip = _hitContainer["bracket" + bracketNumber];
            if(shellApi.checkEvent("removed_bracket_" + bracketNumber))
            {
               clip.parent.removeChild(clip);
            }
            else
            {
               BitmapUtils.convertContainer(clip,bitmapQuailty);
               bracket = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
               bracket.add(new Id(clip.name)).add(new SceneInteraction());
               InteractionCreator.addToEntity(bracket,["click"],clip);
               interaction = bracket.get(SceneInteraction);
               interaction.minTargetDelta.x = 25;
               interaction.minTargetDelta.y = 100;
               interaction.offsetX = 25;
               interaction.validCharStates = new <String>["stand","walk"];
               if(i % 2 == 0)
               {
                  interaction.offsetX *= -1;
               }
               interaction.autoSwitchOffsets = false;
               ToolTipCreator.addToEntity(bracket);
               clip = clip["screwHead"];
               clip.mouseEnabled = false;
               clip.x += clip.parent.x;
               clip.y += clip.parent.y;
               screw = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
               TimelineUtils.convertClip(clip,this,screw,null,false);
               screw.add(new Id("screw" + bracketNumber));
               DisplayUtils.moveToOverUnder(clip,_hitContainer["bracket" + bracketNumber]);
               if(bracketNumber == 2)
               {
                  interaction.reached.add(Command.create(autoDropBracket,bracketNumber));
                  Display(screw.get(Display)).alpha = 0;
                  data = new WaveMotionData("rotation",0);
                  wave = new WaveMotion();
                  wave.add(data);
                  bracket.add(wave);
               }
               else
               {
                  interaction.reached.add(Command.create(unscrewBracket,bracketNumber,false));
               }
            }
            i++;
         }
      }
      
      private function stressBracket(beam:Entity, motionDetected:Boolean, display:Entity) : void
      {
         var tween:Tween = null;
         var data:WaveMotionData = WaveMotion(display.get(WaveMotion)).data[0];
         var bracket:Entity = getEntityById("bracket2");
         if(motionDetected)
         {
            data.magnitude = 2;
            if(bracket != null)
            {
               data = WaveMotion(bracket.get(WaveMotion)).data[0];
               data.magnitude = 15;
            }
         }
         else
         {
            tween = new Tween(data,"magnitude",Linear.easeNone,2 / 2,0,1,true);
            tween.start();
            if(bracket != null)
            {
               data = WaveMotion(bracket.get(WaveMotion)).data[0];
               tween = new Tween(data,"magnitude",Linear.easeNone,15 / 2,0,1,true);
               tween.start();
            }
         }
      }
      
      private function useScrewDriver() : void
      {
         var bracket:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var i:int = 0;
         for(i = 1; i <= 4; )
         {
            bracket = getEntityById("bracket" + i);
            if(bracket != null)
            {
               if(EntityUtils.distanceBetween(super.player,bracket) < 500)
               {
                  if(i != 2)
                  {
                     _usingScrewDriver = true;
                  }
                  sceneInteraction = bracket.get(SceneInteraction);
                  sceneInteraction.activated = true;
                  return;
               }
            }
            i++;
         }
      }
      
      private function autoDropBracket(player:Entity, bracket:Entity, bracketNumber:int) : void
      {
         var screw:Entity = getEntityById("screw" + bracketNumber);
         CharUtils.setAnim(player,Push);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(dropBracket,screw,bracket,bracketNumber)));
         lockControl();
      }
      
      private function unscrewBracket(player:Entity, bracket:Entity, bracketNumber:int, usingScrewDriver:Boolean) : void
      {
         var screw:Entity = null;
         if(!_usingScrewDriver)
         {
            Dialog(player.get(Dialog)).sayById("on_tight");
         }
         else
         {
            AudioUtils.play(this,"effects/rusty_valve_01.mp3");
            _usingScrewDriver = false;
            SkinUtils.setSkinPart(player,"item2","armyknife",false);
            if(bracketNumber % 2 == 0)
            {
               CharUtils.setDirection(player,true);
            }
            else
            {
               CharUtils.setDirection(player,false);
            }
            SceneUtil.lockInput(this);
            CharUtils.setAnim(player,Knock);
            screw = getEntityById("screw" + bracketNumber);
            TweenUtils.entityTo(screw,Spatial,1,{
               "rotation":-360,
               "scale":1.5,
               "ease":Linear.easeNone,
               "onComplete":Command.create(dropBracket,screw,bracket,bracketNumber)
            });
         }
      }
      
      private function dropBracket(screw:Entity, bracket:Entity, bracketNumber:int) : void
      {
         var seesawNumber:int = 0;
         var oppositeBracket:int = bracketNumber + 1;
         if(bracketNumber % 2 == 0)
         {
            oppositeBracket = bracketNumber - 1;
         }
         if(shellApi.checkEvent("removed_bracket_" + oppositeBracket))
         {
            seesawNumber = 1;
            if(bracketNumber > 2)
            {
               seesawNumber = 2;
            }
            getEntityById("seesaw" + seesawNumber).add(new SeeSaw(20,20,-20,20,getEntityById("tiltFloor" + seesawNumber)));
         }
         AudioUtils.play(this,"effects/metal_hit_01.mp3");
         CharUtils.setState(player,"stand");
         Timeline(screw.get(Timeline)).gotoAndStop("side");
         var screwSpatial:Spatial = screw.get(Spatial);
         var bracketSpatial:Spatial = bracket.get(Spatial);
         SceneInteraction(bracket.get(SceneInteraction)).reached.removeAll();
         TweenUtils.entityTo(screw,Spatial,1,{
            "rotation":360,
            "x":screwSpatial.x + 100,
            "y":screwSpatial.y + 750,
            "ease":Linear.easeIn
         });
         TweenUtils.entityTo(bracket,Spatial,1.5,{
            "rotation":360,
            "x":bracketSpatial.x + 100,
            "y":bracketSpatial.y + 750,
            "ease":Linear.easeIn,
            "onComplete":Command.create(removeBracket,screw,bracket,bracketNumber)
         });
      }
      
      private function removeBracket(screw:Entity, bracket:Entity, bracketNumber:int) : void
      {
         AudioUtils.play(this,"effects/metal_impact_06.mp3");
         removeEntity(screw);
         removeEntity(bracket);
         shellApi.completeEvent("removed_bracket_" + bracketNumber);
         SkinUtils.emptySkinPart(player,"item2",true);
         returnToPlayer();
      }
      
      private function setUpFallZone() : void
      {
         var fallZone:Zone = getEntityById("fallInTreeZone").get(Zone);
         fallZone.pointHit = true;
         fallZone.entered.add(fallInTree);
         var clip:MovieClip = _hitContainer["hollowTreeFront"];
         var treeFront:Entity = EntityUtils.createSpatialEntity(this,bitmapToSprite(clip,true,true));
         treeFront.add(new Id("treeFront"));
         clip = _hitContainer["treeMask"];
         var treeMask:Entity = EntityUtils.createSpatialEntity(this,bitmapToSprite(clip,true,true));
         treeMask.add(new Id("treeMask"));
      }
      
      private function fallInTree(zoneId:String, charId:String) : void
      {
         AudioUtils.play(this,"effects/chute_01.mp3");
         lockControl();
         var tree:DisplayObjectContainer = EntityUtils.getDisplayObject(getEntityById("treeFront"));
         var playerDisplay:DisplayObjectContainer = player.get(Display).displayObject;
         playerDisplay.mask = EntityUtils.getDisplayObject(getEntityById("treeMask"));
         DisplayUtils.moveToOverUnder(playerDisplay,tree,false);
         var destination:MovieClip = _hitContainer["destination"];
         TweenUtils.entityTo(player,Spatial,1,{
            "x":destination.x,
            "y":destination.y,
            "rotation":0,
            "ease":Linear.easeOut,
            "onComplete":fallOutOfTree
         });
         MotionUtils.zeroMotion(player);
         Motion(player.get(Motion)).pause = true;
         var hat:Entity = getEntityById("hardHat");
         if(hat != null)
         {
            hat.add(new Item());
         }
      }
      
      private function fallOutOfTree() : void
      {
         AudioUtils.play(this,"effects/sand_bag_01.mp3");
         var display:Display = player.get(Display);
         display.moveToFront();
         display.displayObject.mask = null;
         CharUtils.setAnim(player,Dizzy);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,returnToPlayer));
         MotionUtils.zeroMotion(player);
      }
      
      private function setUpDropStep() : void
      {
         var stairs:Entity = null;
         var clip:MovieClip = _hitContainer["dropstep"];
         var dropSteps:Entity = EntityUtils.createSpatialEntity(this,bitmapToSprite(clip,true,true));
         dropSteps.add(new Id("dropStep"));
         DisplayUtils.moveToOverUnder(EntityUtils.getDisplayObject(dropSteps),clip);
         clip = _hitContainer["smallgear"];
         var stepGear:Entity = EntityUtils.createSpatialEntity(this,bitmapToSprite(clip,true,true));
         stepGear.add(new Id("stepGear"));
         DisplayUtils.moveToOverUnder(EntityUtils.getDisplayObject(stepGear),clip);
         clip = _hitContainer["Lever"];
         BitmapUtils.convertContainer(clip,bitmapQuailty);
         var lever:Entity = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
         lever.add(new Id("leverBase")).add(new SceneInteraction());
         InteractionCreator.addToEntity(lever,["click"],clip);
         var interaction:SceneInteraction = lever.get(SceneInteraction);
         interaction.minTargetDelta = new Point(10,25);
         interaction.reached.add(pullLever);
         ToolTipCreator.addToEntity(lever);
         if(!shellApi.checkEvent("dropped_stairs"))
         {
            stairs = getEntityById("dropLadder");
            stairs.remove(Platform);
            Spatial(dropSteps.get(Spatial)).rotation = 120;
            Spatial(stepGear.get(Spatial)).rotation = -90;
         }
         else
         {
            Spatial(stepGear.get(Spatial)).rotation = 90;
         }
         clip = clip["lever"];
         lever = EntityUtils.createSpatialEntity(this,clip,clip.parent);
         lever.add(new Id("lever"));
      }
      
      private function pullLever(player:Entity, base:Entity) : void
      {
         lockControl();
         var drop:Boolean = !shellApi.checkEvent("dropped_stairs");
         var baseSpatial:Spatial = base.get(Spatial);
         var playerSpatial:Spatial = player.get(Spatial);
         CharUtils.setDirection(player,!drop);
         CharUtils.setAnim(player,Pull);
         var direction:int = -1;
         if(drop)
         {
            direction = 1;
         }
         AudioUtils.play(this,"effects/gears_16.mp3");
         TweenUtils.entityTo(player,Spatial,1,{"x":baseSpatial.x + 50 * direction});
         var lever:Entity = getEntityById("lever");
         TweenUtils.entityTo(lever,Spatial,1,{
            "rotation":60 * direction,
            "onComplete":Command.create(resetLever,lever,drop)
         });
      }
      
      private function resetLever(lever:Entity, drop:Boolean) : void
      {
         AudioUtils.play(this,"effects/gears_17.mp3");
         CharUtils.setState(player,"stand");
         TweenUtils.entityTo(lever,Spatial,1,{
            "rotation":0,
            "onComplete":Command.create(dropStairs,drop)
         });
      }
      
      private function dropStairs(dropSteps:Boolean) : void
      {
         var stairs:Entity = getEntityById("dropStep");
         var gear:Entity = getEntityById("stepGear");
         var platforms:Entity = getEntityById("dropLadder");
         SceneUtil.setCameraTarget(this,stairs);
         if(dropSteps)
         {
            AudioUtils.play(this,"effects/creaky_metal_11.mp3");
            platforms.add(new Platform());
            shellApi.completeEvent("dropped_stairs");
            TweenUtils.entityTo(stairs,Spatial,3,{
               "rotation":0,
               "ease":Bounce.easeOut,
               "onComplete":stairsDropped
            });
            TweenUtils.entityTo(gear,Spatial,3,{
               "rotation":90,
               "ease":Bounce.easeOut
            });
            SceneUtil.addTimedEvent(this,new TimedEvent(1,2,bounceLadder));
            SceneUtil.addTimedEvent(this,new TimedEvent(2.5,1,bounceLadder));
         }
         else
         {
            platforms.remove(Platform);
            shellApi.removeEvent("dropped_stairs");
            TweenUtils.entityTo(stairs,Spatial,3,{
               "rotation":120,
               "ease":Linear.easeNone,
               "onComplete":stairsDropped
            });
            TweenUtils.entityTo(gear,Spatial,3,{
               "rotation":-90,
               "ease":Linear.easeNone
            });
         }
         AudioUtils.play(this,"effects/" + "gears_heavy_01_loop.mp3",1,true);
      }
      
      private function bounceLadder() : void
      {
         AudioUtils.stop(this,"effects/" + "gears_heavy_01_loop.mp3");
         AudioUtils.play(this,"effects/metal_impact_03.mp3");
      }
      
      private function stairsDropped() : void
      {
         AudioUtils.stop(this,"effects/" + "gears_heavy_01_loop.mp3");
         returnToPlayer();
      }
      
      private function setUpPulley() : void
      {
         this.player.add(new Mass(30));
         var pulleyConnector:PulleyConnecter = new PulleyConnecter();
         var leftPlatform:Entity = getEntityById("leftPlatform");
         var rightPlatform:Entity = getEntityById("rightPlatform");
         leftPlatform.add(pulleyConnector);
         rightPlatform.add(pulleyConnector);
         rightPlatform.add(new Mass(80));
         leftPlatform.add(new Mass(80));
         var leftPulleyObject:PulleyObject = new PulleyObject(rightPlatform,4200);
         leftPulleyObject.startMoving.add(pulleyStartMoving);
         leftPulleyObject.stopMoving.add(pulleyStopMoving);
         leftPulleyObject.wheel = bitmapToSprite(_hitContainer["pulleywheel1"],true,true);
         leftPulleyObject.wheelSpeedMultiplier = -0.35;
         leftPlatform.add(leftPulleyObject);
         leftPlatform.add(new Audio());
         leftPlatform.add(new AudioRange(600));
         var rightPulleyObject:PulleyObject = new PulleyObject(leftPlatform,4200);
         rightPulleyObject.startMoving.add(pulleyStartMoving);
         rightPulleyObject.stopMoving.add(pulleyStopMoving);
         rightPulleyObject.wheel = bitmapToSprite(_hitContainer["pulleywheel2"],true,true);
         rightPulleyObject.wheelSpeedMultiplier = 0.35;
         rightPlatform.add(rightPulleyObject);
         rightPlatform.add(new Audio());
         rightPlatform.add(new AudioRange(600));
         var displayEntity:Entity = getEntityById("pulleyFloorLeft");
         var display:Display = displayEntity.get(Display);
         display.swapDisplayObject(bitmapToSprite(display.displayObject));
         display.disableMouse();
         var leftSpatial:Spatial = displayEntity.get(Spatial);
         var rope1:Entity = EntityUtils.createSpatialEntity(this,bitmapToSprite(_hitContainer["cableLeft"],true,true));
         rope1.add(new PulleyRope(rope1.get(Spatial),leftSpatial));
         displayEntity = getEntityById("pulleyFloorRight");
         display = displayEntity.get(Display);
         display.swapDisplayObject(bitmapToSprite(display.displayObject));
         display.disableMouse();
         var rightSpatial:Spatial = displayEntity.get(Spatial);
         var rope2:Entity = EntityUtils.createSpatialEntity(this,bitmapToSprite(_hitContainer["cableRight"],true,true));
         rope2.add(new PulleyRope(rope2.get(Spatial),rightSpatial));
         this.addSystem(new PulleySystem(),14);
      }
      
      private function bitmapToSprite(display:DisplayObjectContainer, remove:Boolean = false, add:Boolean = false) : Sprite
      {
         var sprite:Sprite = BitmapUtils.createBitmapSprite(display,bitmapQuailty);
         if(add)
         {
            _hitContainer.addChild(sprite);
         }
         DisplayUtils.moveToOverUnder(sprite,display);
         if(remove)
         {
            _hitContainer.removeChild(display);
         }
         return sprite;
      }
      
      private function pulleyStartMoving(entity:Entity) : void
      {
         var audio:Audio = entity.get(Audio);
         audio.play("effects/wheel_squeak_04_loop.mp3",true,["position","fade"]);
      }
      
      private function pulleyStopMoving(entity:Entity) : void
      {
         var audio:Audio = entity.get(Audio);
         audio.stop("effects/wheel_squeak_04_loop.mp3");
      }
   }
}

