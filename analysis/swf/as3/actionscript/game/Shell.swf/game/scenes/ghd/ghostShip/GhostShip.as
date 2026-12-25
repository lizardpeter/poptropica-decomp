package game.scenes.ghd.ghostShip
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Children;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.Door;
   import game.components.hit.Zone;
   import game.components.motion.Edge;
   import game.components.render.Light;
   import game.components.render.LightOverlay;
   import game.components.render.LightRange;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.PointItem;
   import game.data.animation.entity.character.Tremble;
   import game.scenes.ghd.GalacticHotDogScene;
   import game.systems.render.LightRangeSystem;
   import game.systems.render.LightSystem;
   import game.systems.scene.DoorSystem;
   import game.systems.timeline.TimelineVariableSystem;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   
   public class GhostShip extends GalacticHotDogScene
   {
      
      private var _piece1:Entity;
      
      private var _piece2:Entity;
      
      private var _piece3:Entity;
      
      private var _hand:Entity;
      
      private var _captain:Entity;
      
      private var _exitDoor:Entity;
      
      private var _head:Entity;
      
      private var BOX_OPEN:String = "effects/door_hydrolics_open_01.mp3";
      
      private var BARREL_OPEN:String = "effects/squish_05.mp3";
      
      private var HAND_OPEN:String = "effects/openDoor_creakyGrill.mp3";
      
      private var GROWL:String = "effects/bear_growl_02.mp3";
      
      private var GATE_SOUND:String = "effects/door_hatch_01.mp3";
      
      private var LEVER_SOUND:String = "effects/machineLever.mp3";
      
      private var HAND_SHAKE:String = "effects/shake_machine_01.mp3";
      
      public function GhostShip()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ghd/ghostShip/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
      }
      
      private function backToShip(... p) : void
      {
         DoorSystem(getSystem(DoorSystem)).openDoor(_exitDoor);
      }
      
      override protected function addCharacterDialog(container:Sprite) : void
      {
         setupCaptain();
         super.addCharacterDialog(container);
      }
      
      override public function loaded() : void
      {
         super.loaded();
         addSystem(new TimelineVariableSystem());
         PerformanceUtils.determineAndSetDefaultBitmapQuality();
         shellApi.eventTriggered.add(handleEventTriggered);
         setupPieces();
         setupBoxes();
         setupBarrels();
         setupHand();
         setupDoors();
         setupOverlay();
         _exitDoor = getEntityById("door1");
         _exitDoor.add(new Sleep(false,true));
         var door:Door = _exitDoor.get(Door);
         door.opened = true;
         var inter:SceneInteraction = _exitDoor.get(SceneInteraction);
         inter.reached.add(handleDoor);
      }
      
      private function setupOverlay() : void
      {
         addLight(super.shellApi.player,400,0.7,true,false,0,51);
      }
      
      private function handleDoor(p:Entity, doorEnt:Entity) : void
      {
         if(shellApi.checkEvent("got_all_map_pieces"))
         {
            backToShip();
         }
         else
         {
            Dialog(player.get(Dialog)).sayById("needPieces");
         }
      }
      
      private function setupPieces() : void
      {
         var clip:MovieClip = null;
         var sceneInteraction:SceneInteraction = null;
         if(!shellApi.checkEvent("got_map_1"))
         {
            clip = _hitContainer["piece1"];
            _piece1 = EntityUtils.createMovingTimelineEntity(this,clip,_hitContainer,false);
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapTimelineCreator.convertToBitmapTimeline(_piece1,null,true,null,PerformanceUtils.defaultBitmapQuality);
            }
            _piece1.add(new Id("piece1"));
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["piece1"]);
         }
         if(!shellApi.checkEvent("got_map_2"))
         {
            clip = _hitContainer["piece2"];
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            }
            _piece2 = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            _piece2.add(new Id("piece2"));
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["piece2"]);
         }
         if(!shellApi.checkEvent("got_map_3"))
         {
            clip = _hitContainer["piece3"];
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            }
            _piece3 = EntityUtils.createSpatialEntity(this,clip,_hitContainer);
            _piece3.add(new Id("piece3"));
            InteractionCreator.addToEntity(_piece3,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.addOnce(getPiece);
            _piece3.add(sceneInteraction);
            ToolTipCreator.addToEntity(_piece3);
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["piece3"]);
         }
      }
      
      private function setupBoxes() : void
      {
         var box:Entity = null;
         var clip:MovieClip = null;
         var boxSequence:BitmapSequence = null;
         var i:int = 0;
         var sceneInteraction:SceneInteraction = null;
         var zone:Zone = null;
         for(i = 0; i < 3; )
         {
            clip = _hitContainer["box" + i];
            box = EntityUtils.createMovingTimelineEntity(this,clip,_hitContainer);
            box.add(new Id("box" + i));
            if(PerformanceUtils.qualityLevel < 60)
            {
               if(!boxSequence)
               {
                  boxSequence = BitmapTimelineCreator.createSequence(clip,true,PerformanceUtils.defaultBitmapQuality);
               }
               BitmapTimelineCreator.convertToBitmapTimeline(box,clip,true,boxSequence,PerformanceUtils.defaultBitmapQuality);
            }
            InteractionCreator.addToEntity(box,["click"]);
            sceneInteraction = new SceneInteraction();
            box.add(sceneInteraction);
            ToolTipCreator.addToEntity(box);
            if(i == 1)
            {
               zone = getEntityById("boxZone").get(Zone);
               zone.entered.addOnce(Command.create(openBoxGhost,box));
            }
            else
            {
               sceneInteraction.reached.addOnce(openBox);
            }
            i++;
         }
         clip = _hitContainer["head"];
         _head = EntityUtils.createMovingTimelineEntity(this,clip,_hitContainer);
         _head.add(new Id("head"));
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapTimelineCreator.convertToBitmapTimeline(_head,clip,true,null,PerformanceUtils.defaultBitmapQuality);
         }
      }
      
      private function openBoxGhost(z:String, p:String, box:Entity) : void
      {
         openBox(null,box);
      }
      
      private function openBox(j:*, box:Entity) : void
      {
         var tl:Timeline = box.get(Timeline);
         tl.gotoAndPlay("opening");
         tl.handleLabel("end",Command.create(showPiece,box));
         AudioUtils.play(this,BOX_OPEN,1,false);
      }
      
      private function showPiece(box:Entity) : void
      {
         var sceneInteraction:SceneInteraction = null;
         var bId:String = Id(box.get(Id)).id;
         if(bId == "box1")
         {
            scarePlayer(true);
            Timeline(_head.get(Timeline)).gotoAndPlay("roar");
            AudioUtils.play(this,GROWL,1);
         }
         else if(bId == "box2")
         {
            if(_piece2)
            {
               InteractionCreator.addToEntity(_piece2,["click"]);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.addOnce(getPiece);
               _piece2.add(sceneInteraction);
               ToolTipCreator.addToEntity(_piece2);
            }
         }
         else if(bId == "barrel1")
         {
            if(_piece1)
            {
               InteractionCreator.addToEntity(_piece1,["click"]);
               sceneInteraction = new SceneInteraction();
               sceneInteraction.reached.addOnce(getPiece);
               _piece1.add(sceneInteraction);
               ToolTipCreator.addToEntity(_piece1);
            }
         }
      }
      
      private function getPiece(player:Entity, piece:Entity) : void
      {
         var firstPiece:Boolean = !shellApi.checkHasItem("map_o_sphere");
         if(firstPiece)
         {
            shellApi.getItem("map_o_sphere",null,true);
            Dialog(player.get(Dialog)).sayById("gotPiece");
         }
         else
         {
            shellApi.showItem("map_o_sphere",null);
         }
         switch(piece.get(Id).id)
         {
            case "piece1":
               shellApi.triggerEvent("got_map_1",true);
               SceneUtil.addTimedEvent(this,new TimedEvent(1,1,checkFinish));
               break;
            case "piece2":
               shellApi.triggerEvent("got_map_2",true);
               SceneUtil.addTimedEvent(this,new TimedEvent(1,1,checkFinish));
               break;
            case "piece3":
               shellApi.triggerEvent("got_map_3",true);
               if(firstPiece)
               {
                  SceneUtil.lockInput(this,true);
                  Dialog(player.get(Dialog)).complete.addOnce(captainSpeaks);
               }
               else
               {
                  SceneUtil.addTimedEvent(this,new TimedEvent(1.1,1,captainSpeaks));
               }
         }
         removeEntity(piece);
      }
      
      private function checkFinish(... p) : void
      {
         if(shellApi.checkEvent("got_all_map_pieces"))
         {
            Dialog(player.get(Dialog)).sayById("leave");
         }
      }
      
      private function setupBarrels() : void
      {
         var barrel:Entity = null;
         var clip:MovieClip = null;
         var sequence:* = null;
         var i:int = 0;
         var sceneInteraction:SceneInteraction = null;
         var light:Entity = null;
         var j:int = 0;
         for(i = 0; i < 5; )
         {
            clip = _hitContainer["barrel" + i];
            barrel = EntityUtils.createMovingTimelineEntity(this,clip,_hitContainer);
            barrel.add(new Id("barrel" + i));
            if(i == 1)
            {
               if(_piece1)
               {
                  DisplayUtils.moveToTop(EntityUtils.getDisplayObject(_piece1));
               }
               DisplayUtils.moveToTop(EntityUtils.getDisplayObject(barrel));
               DisplayUtils.moveToTop(EntityUtils.getDisplayObject(player));
            }
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapTimelineCreator.convertToBitmapTimeline(barrel,clip,true,null,PerformanceUtils.defaultBitmapQuality);
            }
            InteractionCreator.addToEntity(barrel,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.addOnce(openBarrel);
            barrel.add(sceneInteraction);
            ToolTipCreator.addToEntity(barrel);
            i++;
         }
         for(j = 0; j < 5; )
         {
            clip = _hitContainer["bButton" + j];
            light = EntityUtils.createMovingTimelineEntity(this,clip,_hitContainer,true,20);
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapTimelineCreator.convertToBitmapTimeline(light,clip,true,null,PerformanceUtils.defaultBitmapQuality);
            }
            j++;
         }
      }
      
      private function openBarrel(j:*, barrel:Entity) : void
      {
         var tl:Timeline = barrel.get(Timeline);
         tl.gotoAndPlay("appear");
         tl.handleLabel("end",Command.create(showPiece,barrel));
         if(barrel.get(Id).id == "barrel1")
         {
            if(_piece1)
            {
               Timeline(_piece1.get(Timeline)).gotoAndPlay("appear");
            }
         }
         else if(barrel.get(Id).id == "barrel0")
         {
            tl.handleLabel("end",growl);
         }
         AudioUtils.play(this,BARREL_OPEN,1,false);
      }
      
      private function growl(... p) : void
      {
         scarePlayer();
         AudioUtils.play(this,GROWL,1,false);
      }
      
      private function setupHand() : void
      {
         var sequence:* = null;
         var clip:MovieClip = _hitContainer["hand"];
         _hand = EntityUtils.createMovingTimelineEntity(this,clip,_hitContainer);
         _hand.add(new Id("hand"));
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapTimelineCreator.convertToBitmapTimeline(_hand,clip,true,null,PerformanceUtils.defaultBitmapQuality);
         }
         var handZone:Zone = getEntityById("handZone").get(Zone);
         handZone.entered.addOnce(shakeHand);
      }
      
      private function shakeHand(... p) : void
      {
         var tl:Timeline = _hand.get(Timeline);
         tl.gotoAndPlay("shake");
         AudioUtils.play(this,HAND_SHAKE,1,false);
      }
      
      private function openHand(... p) : void
      {
         SceneUtil.setCameraTarget(this,_hand);
         var tl:Timeline = _hand.get(Timeline);
         tl.gotoAndPlay("appear");
         scarePlayer(true,false);
         AudioUtils.play(this,HAND_OPEN,1,false);
      }
      
      private function scarePlayer(lock:Boolean = true, jumpBack:Boolean = true) : void
      {
         CharUtils.setAnim(player,Grief);
         CharacterMotionControl(player.get(CharacterMotionControl)).spinEnd = true;
         var plTl:Timeline = Timeline(player.get(Timeline));
         if(lock)
         {
            SceneUtil.lockInput(this,true);
            plTl.handleLabel("end",unlock);
         }
         MotionUtils.zeroMotion(player,"x");
         if(jumpBack)
         {
            plTl.handleLabel("end",run);
         }
      }
      
      private function run(... p) : void
      {
         var targ:Point = EntityUtils.getPosition(player);
         targ.x -= 300;
         CharUtils.moveToTarget(player,targ.x,targ.y);
      }
      
      private function unlock(... p) : void
      {
         SceneUtil.lockInput(this,false,false);
         SceneUtil.setCameraTarget(this,player);
      }
      
      private function setupCaptain() : void
      {
         var clip:MovieClip = _hitContainer["captain"];
         _captain = EntityUtils.createMovingTimelineEntity(this,clip,null,false,28);
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapTimelineCreator.convertToBitmapTimeline(_captain,clip,true,null,PerformanceUtils.defaultBitmapQuality,28);
         }
         var dialog:Dialog = new Dialog();
         dialog.faceSpeaker = false;
         dialog.dialogPositionPercents = new Point(1.2,1);
         dialog.start.add(Command.create(runTalk,_captain));
         dialog.complete.add(Command.create(runIdle,_captain));
         runIdle(null,_captain);
         _captain.add(dialog);
         _captain.add(new Id("captain"));
         _captain.add(new Edge(50,50,50,50));
         var character:Character = new Character();
         character.costumizable = false;
         _captain.add(character);
      }
      
      private function runIdle(junk:*, char:Entity) : void
      {
         var timeline:Timeline = char.get(Timeline);
         timeline.gotoAndPlay("slumping");
      }
      
      private function runTalk(junk:*, char:Entity) : void
      {
         var timeline:Timeline = char.get(Timeline);
         timeline.gotoAndPlay("waking");
      }
      
      private function captainSpeaks(... p) : void
      {
         SceneUtil.setCameraTarget(this,_captain);
         scarePlayer(true,false);
         Timeline(player.get(Timeline)).handleLabel("end",doFear);
         Dialog(_captain.get(Dialog)).sayById("rage");
         Dialog(_captain.get(Dialog)).complete.addOnce(captainDead);
         Dialog(player.get(Dialog)).complete.addOnce(checkFinish);
         AudioUtils.play(this,GROWL,1,false);
      }
      
      private function doFear(... p) : void
      {
         CharUtils.setAnim(player,Tremble,false,300);
      }
      
      private function captainDead(... p) : void
      {
         SceneUtil.setCameraTarget(this,player);
         SceneUtil.lockInput(this,false);
         Timeline(player.get(Timeline)).gotoAndPlay("stopSweat");
      }
      
      private function setupDoors() : void
      {
         var gateClip:MovieClip = null;
         var leverClip:MovieClip = null;
         var gate:Entity = null;
         var lever:Entity = null;
         var leverSeq:BitmapSequence = null;
         var gateSeq:BitmapSequence = null;
         var i:int = 0;
         var sceneInteraction:SceneInteraction = null;
         if(PerformanceUtils.qualityLevel < 60)
         {
            leverSeq = BitmapTimelineCreator.createSequence(_hitContainer["lever0"],true,PerformanceUtils.defaultBitmapQuality);
            gateSeq = BitmapTimelineCreator.createSequence(_hitContainer["gate0"],true,PerformanceUtils.defaultBitmapQuality);
         }
         for(i = 0; i < 3; )
         {
            gateClip = _hitContainer["gate" + i];
            gate = EntityUtils.createMovingTimelineEntity(this,gateClip,_hitContainer,false);
            gate.add(new Sleep(false,true));
            gate.add(new Id("gate" + i));
            leverClip = _hitContainer["lever" + i];
            lever = EntityUtils.createMovingTimelineEntity(this,leverClip,_hitContainer,false);
            lever.add(new Id("lever" + i));
            if(PerformanceUtils.qualityLevel < 60)
            {
               BitmapTimelineCreator.convertToBitmapTimeline(gate,null,true,gateSeq,PerformanceUtils.defaultBitmapQuality);
               BitmapTimelineCreator.convertToBitmapTimeline(lever,null,true,leverSeq,PerformanceUtils.defaultBitmapQuality);
            }
            InteractionCreator.addToEntity(lever,["click"]);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.minTargetDelta = new Point(50,60);
            sceneInteraction.reached.addOnce(Command.create(openGate,gate));
            if(i == 1)
            {
               sceneInteraction.reached.add(enableHand);
            }
            lever.add(sceneInteraction);
            ToolTipCreator.addToEntity(lever);
            lever.add(new Children(getEntityById("gate" + i + "B")));
            i++;
         }
      }
      
      private function enableHand(... p) : void
      {
         var handZone:Zone = getEntityById("handZone").get(Zone);
         handZone.entered.addOnce(openHand);
      }
      
      private function openGate(p:Entity, lever:Entity, gate:Entity) : void
      {
         CharUtils.setAnim(player,PointItem);
         var playerTL:Timeline = player.get(Timeline);
         var gateTl:Timeline = gate.get(Timeline);
         var leverTl:Timeline = lever.get(Timeline);
         playerTL.handleLabel("pointing",Command.create(leverTl.gotoAndPlay,"down"));
         playerTL.handleLabel("end",Command.create(seeGate,gate));
         playerTL.handleLabel("end",Command.create(gateTl.gotoAndPlay,"closed"));
         var sceneInteraction:SceneInteraction = lever.get(SceneInteraction);
         sceneInteraction.reached.addOnce(Command.create(closeGate,gate));
         Children(lever.get(Children)).children[0].add(new Sleep(true,true));
         AudioUtils.playSoundFromEntity(lever,LEVER_SOUND,700,0.25,1.25,Quad.easeInOut);
      }
      
      private function seeGate(gate:Entity) : void
      {
         SceneUtil.setCameraTarget(this,gate);
         AudioUtils.playSoundFromEntity(gate,GATE_SOUND,700,0.25,1.25,Quad.easeInOut);
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,Command.create(SceneUtil.setCameraTarget,this,player)));
      }
      
      private function closeGate(p:Entity, lever:Entity, gate:Entity) : void
      {
         CharUtils.setAnim(player,PointItem);
         var playerTL:Timeline = player.get(Timeline);
         var gateTl:Timeline = gate.get(Timeline);
         var leverTl:Timeline = lever.get(Timeline);
         playerTL.handleLabel("pointing",Command.create(leverTl.gotoAndPlay,"up"));
         playerTL.handleLabel("end",Command.create(seeGate,gate));
         playerTL.handleLabel("end",Command.create(gateTl.gotoAndStop,"closed"));
         var sceneInteraction:SceneInteraction = lever.get(SceneInteraction);
         sceneInteraction.reached.addOnce(Command.create(openGate,gate));
         Children(lever.get(Children)).children[0].add(new Sleep(false,true));
         AudioUtils.playSoundFromEntity(lever,LEVER_SOUND,700,0.25,1.25,Quad.easeInOut);
      }
      
      public function addLight(entity:Entity, radius:Number = 200, darkAlpha:Number = 0.9, gradient:Boolean = true, useRange:Boolean = false, color:uint = 153, shipColor:uint = 0, lightAlpha:Number = 0, horizontalRange:Boolean = false, minRange:Number = NaN, maxRange:Number = NaN) : Entity
      {
         var lightOverlay:Sprite = null;
         var display:Display = null;
         var lightOverlayEntity:Entity = super.getEntityById("lightOverlay");
         if(lightOverlayEntity == null)
         {
            super.addSystem(new LightSystem());
            lightOverlay = new Sprite();
            super.overlayContainer.addChildAt(lightOverlay,0);
            lightOverlay.mouseEnabled = false;
            lightOverlay.mouseChildren = false;
            lightOverlay.graphics.clear();
            lightOverlay.graphics.beginFill(color,darkAlpha);
            lightOverlay.graphics.drawRect(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
            display = new Display(lightOverlay);
            display.isStatic = true;
            lightOverlayEntity = new Entity();
            lightOverlayEntity.add(new Spatial());
            lightOverlayEntity.add(display);
            lightOverlayEntity.add(new Id("lightOverlay"));
            lightOverlayEntity.add(new LightOverlay(darkAlpha,color));
            super.addEntity(lightOverlayEntity);
            if(useRange)
            {
               super.addSystem(new LightRangeSystem());
               if(isNaN(minRange))
               {
                  minRange = 0;
               }
               if(isNaN(maxRange))
               {
                  if(horizontalRange)
                  {
                     maxRange = super.sceneData.cameraLimits.right;
                  }
                  else
                  {
                     maxRange = super.sceneData.cameraLimits.bottom;
                  }
               }
               entity.add(new LightRange(minRange,maxRange,radius,darkAlpha,lightAlpha,horizontalRange));
            }
         }
         if(useRange)
         {
            darkAlpha *= 2;
            radius *= 2;
            lightAlpha *= 2;
         }
         entity.add(new Light(radius,darkAlpha,lightAlpha,gradient,shipColor,color));
         return lightOverlayEntity;
      }
   }
}

