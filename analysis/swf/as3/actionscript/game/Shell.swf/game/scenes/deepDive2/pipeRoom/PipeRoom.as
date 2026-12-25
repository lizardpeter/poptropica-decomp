package game.scenes.deepDive2.pipeRoom
{
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.components.motion.Proximity;
   import game.components.motion.RotateToVelocity;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive1.shared.components.Filmable;
   import game.scenes.deepDive1.shared.components.SubCamera;
   import game.scenes.deepDive1.shared.systems.FishPathSystem;
   import game.scenes.deepDive2.DeepDive2Events;
   import game.scenes.deepDive2.pipeRoom.components.Pipe;
   import game.scenes.deepDive2.pipeRoom.systems.PipeSystem;
   import game.systems.motion.ProximitySystem;
   import game.systems.motion.ThresholdSystem;
   import game.util.BitmapUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class PipeRoom extends SubScene
   {
      
      private var goButton:Entity;
      
      private var movingFish:Entity;
      
      private var tankFish:Entity;
      
      private var extraFish:Entity;
      
      private var piece4:Entity;
      
      private var piece5:Entity;
      
      private var glyph1:Entity;
      
      private var pipes:Vector.<Entity>;
      
      private var pipeLinkMap:Array;
      
      private var pipeTypes:Array;
      
      private var fishPath:Array;
      
      private var pipeRotations:Array;
      
      private var pipeSys:PipeSystem;
      
      private var fishMoving:Boolean = false;
      
      private var highQuality:Boolean;
      
      private var fishInTank:Boolean;
      
      private var pipeRotating:Boolean;
      
      private var _dd2Events:DeepDive2Events;
      
      private var intakePipe:Timeline;
      
      private var buttonTL:Timeline;
      
      private var tankLight:Entity;
      
      private var tankWire:Entity;
      
      private var messagePlaying:Boolean;
      
      private var nextComment:Function;
      
      public function PipeRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive2/pipeRoom/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         _dd2Events = DeepDive2Events(events);
         if(PerformanceUtils.qualityLevel >= 60)
         {
            highQuality = true;
         }
         else
         {
            highQuality = false;
         }
         super.addLight(super.shellApi.player,400,0.4,true,false,51,51);
         var subCamera:SubCamera = super.shellApi.player.get(SubCamera);
         subCamera.angle = 120;
         subCamera.distanceMax = 400;
         subCamera.distanceMin = 0;
         loadPipeTest();
         shellApi.eventTriggered.add(handleEvents);
         setupGlyphs();
         super.loaded();
      }
      
      private function handleEvents(event:String, ... p) : void
      {
         if(event == "got_puzzle_piece_" + 4)
         {
            shellApi.getItem("puzzle_key",null,true);
         }
         else if(event == "got_puzzle_piece_" + 5)
         {
            shellApi.getItem("puzzle_key",null,true);
         }
      }
      
      private function setupGlyphs() : void
      {
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(_hitContainer["filmGlyph1"],PerformanceUtils.defaultBitmapQuality);
         }
         glyph1 = EntityUtils.createSpatialEntity(this,_hitContainer["filmGlyph1"]);
         glyph1.add(new Id("glyph_1"));
         var isCaptured:Boolean = shellApi.checkItemEvent("glyph_" + 4);
         glyph1 = makeFilmable(glyph1,handleFilmed,200,3,true,true,isCaptured);
      }
      
      private function loadPipeTest() : void
      {
         var i:int = 0;
         var clip:DisplayObjectContainer = null;
         var pipe:Entity = null;
         var interaction:Interaction = null;
         var j:int = 0;
         var link:Pipe = null;
         addSystem(new ThresholdSystem(),10);
         pipeSys = PipeSystem(this.addSystem(new PipeSystem()));
         pipes = new Vector.<Entity>();
         BitmapUtils.convertContainer(_hitContainer["staticPipes"],PerformanceUtils.defaultBitmapQuality);
         var startClip:DisplayObjectContainer = _hitContainer["pipeStart"];
         BitmapUtils.convertContainer(startClip,PerformanceUtils.defaultBitmapQuality);
         var startPipe:Entity = EntityUtils.createMovingEntity(this,startClip);
         startPipe.add(new Id("pipeStart"));
         startPipe.get(Display).moveToBack();
         pipes.push(startPipe);
         for(i = 0; i < 16; )
         {
            clip = _hitContainer["pipe" + i];
            BitmapUtils.convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            pipe = EntityUtils.createMovingEntity(this,clip);
            pipe.add(new Id("pipe" + i));
            Display(pipe.get(Display)).moveToBack();
            InteractionCreator.addToEntity(pipe,["click"]);
            ToolTipCreator.addToEntity(pipe);
            pipes.push(pipe);
            interaction = pipe.get(Interaction);
            interaction.click.add(Command.create(rotatePipe,pipe));
            i++;
         }
         var tankClip:MovieClip = _hitContainer["tank"];
         var endPipe:Entity = EntityUtils.createMovingTimelineEntity(this,tankClip,null,false);
         if(PerformanceUtils.qualityLevel < 60)
         {
            endPipe = BitmapTimelineCreator.convertToBitmapTimeline(endPipe,tankClip,true,null,PerformanceUtils.defaultBitmapQuality);
         }
         endPipe.add(new Id("tank"));
         Display(endPipe.get(Display)).moveToBack();
         pipes.push(endPipe);
         setupFish();
         setupButton();
         setupPuzzlePieces();
         pipeLinkMap = [[null,null,null,pipes[1]],[null,pipes[0],null,pipes[2]],[null,pipes[1],pipes[6],pipes[3]],[null,pipes[2],pipes[7],pipes[4]],[null,pipes[3],null,pipes[17]],[pipes[1],null,pipes[9],pipes[6]],[pipes[2],pipes[5],pipes[10],null],[pipes[3],null,pipes[11],pipes[8]],[pipes[4],pipes[7],pipes[12],null],[pipes[5],null,pipes[13],pipes[10]],[pipes[6],pipes[9],pipes[14],pipes[11]],[pipes[7],pipes[10],pipes[15],pipes[12]],[pipes[8],pipes[11],pipes[16],null],[pipes[9],null,null,pipes[14]],[pipes[10],pipes[13],null,pipes[15]],[pipes[11],pipes[14],null,pipes[16]],[pipes[12],pipes[15],null,null],[null,pipes[4],null,null]];
         pipeTypes = [Pipe.TYPE_START,Pipe.TYPE_BAR,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_BAR,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_BAR,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_BAR,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_ANGLE,Pipe.TYPE_END];
         pipeRotations = [0,0,0,1,0,3,2,3,3,0,3,3,0,3,3,2,3,0];
         for(j = 0; j < pipes.length; )
         {
            link = new Pipe(pipeRotations[j],pipeLinkMap[j],pipeTypes[j]);
            pipes[j].add(link);
            if(j == pipes.length - 1)
            {
               link.rotationUpdated = true;
            }
            j++;
         }
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(_hitContainer["tankLights"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(_hitContainer["tankWire"],PerformanceUtils.defaultBitmapQuality);
         }
         tankLight = EntityUtils.createSpatialEntity(this,_hitContainer["tankLights"]["orange"]);
         tankLight.add(new Id("tankLights"));
         tankLight.get(Display).visible = false;
         tankWire = EntityUtils.createSpatialEntity(this,_hitContainer["tankWire"]["orange"]);
         tankWire.add(new Id("tankWire"));
         tankWire.get(Display).visible = false;
         DisplayUtils.moveToTop(_hitContainer["tank"]);
         DisplayUtils.moveToTop(_hitContainer["tankLights"]);
         DisplayUtils.moveToTop(shellApi.player.get(Display).displayObject);
         var intake:Entity = EntityUtils.createMovingTimelineEntity(this,_hitContainer["intakePipe"]);
         if(PerformanceUtils.qualityLevel < 60)
         {
            intake = BitmapTimelineCreator.convertToBitmapTimeline(intake,_hitContainer["intakePipe"],true,null,PerformanceUtils.defaultBitmapQuality);
         }
         intake.add(new Id("intakePipe"));
         intakePipe = intake.get(Timeline);
         if(shellApi.checkEvent("completed_pipes"))
         {
            turnOnTankLights();
            EntityUtils.positionByEntity(tankFish,pipes[pipes.length - 1],false,false);
            tankFish.get(Timeline).gotoAndPlay("goBig");
            fishInTank = true;
            playTankSound();
         }
      }
      
      private function turnOnTankLights() : void
      {
         var tank:Entity = getEntityById("tank");
         Timeline(tank.get(Timeline)).gotoAndStop("on");
         var disp:Display = tankLight.get(Display);
         disp.visible = true;
         disp.alpha = 0;
         disp = tankWire.get(Display);
         disp.visible = true;
         disp.alpha = 0;
         fadeIn(tankWire);
         fadeIn(tankLight);
      }
      
      private function fadeIn(ent:Entity) : void
      {
         if(ent.get(Display).visible)
         {
            TweenUtils.globalTo(this,ent.get(Display),0.9,{
               "alpha":1,
               "onComplete":fadeOut,
               "onCompleteParams":[ent]
            },"pipeGlow",0.1);
         }
      }
      
      private function fadeOut(ent:Entity) : void
      {
         if(ent.get(Display).visible)
         {
            TweenUtils.globalTo(this,ent.get(Display),0.9,{
               "alpha":0.7,
               "onComplete":fadeIn,
               "onCompleteParams":[ent]
            },"pipeGlow",0.1);
         }
      }
      
      private function setupPuzzlePieces() : void
      {
         piece4 = EntityUtils.createMovingEntity(this,_hitContainer["puzzlePiece2"]);
         var pInt:Interaction = InteractionCreator.addToEntity(piece4,["click"]);
         pInt.click.add(pieceComment);
         piece5 = EntityUtils.createMovingEntity(this,_hitContainer["puzzlePiece3"]);
         pInt = InteractionCreator.addToEntity(piece5,["click"]);
         pInt.click.add(pieceComment);
         piece4.add(new Id("puzzlePiece2"));
         piece5.add(new Id("puzzlePiece3"));
         ToolTipCreator.addToEntity(piece4);
         ToolTipCreator.addToEntity(piece5);
         if(shellApi.checkEvent("got_puzzle_piece_" + 4))
         {
            removeEntity(piece4);
            piece4 = null;
         }
         if(shellApi.checkEvent("got_puzzle_piece_" + 5))
         {
            removeEntity(piece5);
            piece5 = null;
         }
      }
      
      private function setupFish() : void
      {
         addSystem(new FishPathSystem(),2);
         movingFish = addFishEntity("puffer0");
         tankFish = addFishEntity("puffer1");
         extraFish = addFishEntity("puffer2");
      }
      
      private function setupButton() : void
      {
         var prox:Proximity = null;
         addSystem(new ProximitySystem());
         goButton = getEntityById("fishButtonInteraction");
         goButton = TimelineUtils.convertClip(EntityUtils.getDisplayObject(goButton) as MovieClip,this,goButton,null,false);
         if(!shellApi.checkEvent("saw_button"))
         {
            prox = new Proximity(800,shellApi.player.get(Spatial));
            prox.entered.addOnce(spotButton);
            goButton.add(prox);
            shellApi.completeEvent("saw_button");
         }
         buttonTL = goButton.get(Timeline);
         var sceneInter:SceneInteraction = goButton.get(SceneInteraction);
         sceneInter.offsetX = 60;
         sceneInter.minTargetDelta.y = 30;
         sceneInter.minTargetDelta.x = 30;
         sceneInter.reached.addOnce(pushButton);
      }
      
      private function pushButton(... p) : void
      {
         buttonTL.gotoAndPlay("up");
         buttonTL.handleLabel("down",Command.create(startFishMove,movingFish));
         TweenUtils.globalTo(this,shellApi.player.get(Spatial),0.9,{"x":shellApi.player.get(Spatial).x + 60},"button_go");
         shellApi.triggerEvent("switchHit");
      }
      
      private function spotButton(... p) : void
      {
         SceneUtil.lockInput(this,true);
         SceneUtil.setCameraTarget(this,goButton,false,0.07);
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,camToSub));
      }
      
      private function camToSub(... p) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,shellApi.player,false,0.1);
      }
      
      private function pieceComment(... p) : void
      {
         playMessage("spotPuzzlePiece");
      }
      
      private function startFishMove(... p) : void
      {
         var pathSpat:Spatial = null;
         var inter:SceneInteraction = null;
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(buttonTL.gotoAndPlay,"down")));
         updateFishPath();
         if(fishPath.length > 0)
         {
            fishMoving = true;
            pathSpat = fishPath[0].get(Spatial);
            TweenUtils.globalTo(this,movingFish.get(Spatial),0.7,{
               "x":pathSpat.x,
               "y":pathSpat.y,
               "ease":Bounce.easeInOut,
               "onComplete":fishNextMove
            });
            if(fishInTank && fishPath[fishPath.length - 1].get(Id).id == "tank")
            {
               fishInTank = false;
               EntityUtils.position(tankFish,2400,600);
            }
         }
         else
         {
            fishMoving = false;
            inter = goButton.get(SceneInteraction);
            inter.reached.addOnce(pushButton);
         }
      }
      
      private function updateFishPath() : void
      {
         fishPath = [];
         pipeSys.updatePath();
         fishPath = pipeSys.currentPath;
         SceneUtil.lockInput(this,true);
         SceneUtil.setCameraTarget(this,movingFish,false,0.08);
         if(!shellApi.checkEvent("used_pipes"))
         {
            shellApi.completeEvent("used_pipes");
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(playMessage,"fishMoved")));
         }
      }
      
      private function fishNextMove(index:int = 0) : void
      {
         var pathSpat:Spatial = null;
         var lastPipe:Pipe = null;
         var movingSpat:Spatial = movingFish.get(Spatial);
         if(index == 0)
         {
            intakePipe.gotoAndPlay("start");
            intakePipe.handleLabel("end",spinFish);
            movingFish.get(Timeline).gotoAndPlay("goBig");
            movingSpat.scaleX *= -1;
            shellApi.triggerEvent("pipeWoosh");
         }
         else if(index == 1)
         {
            movingSpat.scaleX *= -1;
         }
         if(index < fishPath.length)
         {
            shellApi.triggerEvent("fishMove");
            pathSpat = fishPath[index].get(Spatial);
            TweenUtils.globalTo(this,movingSpat,0.7,{
               "x":pathSpat.x,
               "y":pathSpat.y,
               "onComplete":Command.create(fishNextMove,index + 1)
            });
         }
         else
         {
            movingFish.get(Motion).rotationVelocity = 0;
            fishMoving = false;
            lastPipe = fishPath[index - 1].get(Pipe);
            if(!lastPipe.endPiece)
            {
               movePuzzlePiece(fishPath[index - 1]);
               sendFishOffScreen(lastPipe.exitDirection);
            }
            else
            {
               if(!shellApi.checkEvent("completed_pipes"))
               {
                  shellApi.triggerEvent("completed_pipes",true);
                  playMessage("fishTrapped");
                  shellApi.triggerEvent("tankOn");
                  playTankSound();
               }
               turnOnTankLights();
               TweenUtils.globalTo(this,movingSpat,1.2,{"rotation":180});
               replacefish();
            }
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function playTankSound() : void
      {
         var tank:Entity = getEntityById("tank");
         tank.get(Timeline).gotoAndStop("on");
         var audio:Audio = new Audio();
         audio.play("effects/alien_gen_uw.mp3",true,["position"]);
         tank.add(audio);
         tank.add(new AudioRange(950,1.4,2,Quad.easeIn));
      }
      
      private function movePuzzlePiece(lastPipe:Entity) : void
      {
         var id:String = lastPipe.get(Id).id;
         var thresh:Threshold = new Threshold("y","<");
         thresh.threshold = 315;
         var spd:Number = 450;
         if(id == "pipe4" && piece4)
         {
            piece4.get(Motion).velocity.y = -spd;
            piece4.add(new Sleep(false,true));
            thresh.entered.addOnce(Command.create(releasePuzzlePiece,piece4));
            piece4.add(thresh);
            MotionUtils.addWaveMotion(piece4,new WaveMotionData("y",5,0.1),this);
            entityToFront(piece4);
            shellApi.triggerEvent("pieceReleased");
         }
         else if(id == "pipe7" && piece5)
         {
            piece5.get(Motion).velocity.y = -spd;
            piece5.add(new Sleep(false,true));
            thresh.entered.addOnce(Command.create(releasePuzzlePiece,piece5));
            piece5.add(thresh);
            MotionUtils.addWaveMotion(piece5,new WaveMotionData("y",6,0.1),this);
            entityToFront(piece5);
            shellApi.triggerEvent("pieceReleased");
         }
      }
      
      private function releasePuzzlePiece(piece:Entity) : void
      {
         MotionUtils.zeroMotion(piece);
         var inter:Interaction = piece.get(Interaction);
         inter.click.removeAll();
         var sceneInt:SceneInteraction = new SceneInteraction();
         sceneInt.targetX = piece.get(Spatial).x;
         sceneInt.targetY = piece.get(Spatial).y;
         sceneInt.minTargetDelta.x = 20;
         sceneInt.minTargetDelta.y = 20;
         piece.add(sceneInt);
         var prox:Proximity = new Proximity(200,shellApi.player.get(Spatial));
         prox.entered.addOnce(getPuzzlePiece);
         piece.add(prox);
      }
      
      private function getPuzzlePiece(piece:Entity) : void
      {
         var id:String = piece.get(Id).id;
         if(id == "puzzlePiece2")
         {
            shellApi.triggerEvent("got_puzzle_piece_" + 4,true);
            removeEntity(piece4);
            piece4 = null;
         }
         else if(id == "puzzlePiece3")
         {
            shellApi.triggerEvent("got_puzzle_piece_" + 5,true);
            removeEntity(piece5);
            piece5 = null;
         }
         shellApi.getItem("puzzle_key",null);
         shellApi.showItem("puzzle_key",null);
      }
      
      private function sendFishOffScreen(dir:int) : void
      {
         var thresh:Threshold = null;
         var spd:Number = 500;
         var movingSpat:Spatial = movingFish.get(Spatial);
         if(dir == 0)
         {
            movingFish.get(Motion).velocity.y = -spd;
            TweenUtils.globalTo(this,movingSpat,1,{"rotation":-90},"fishMove",0);
            thresh = new Threshold("y","<");
            thresh.threshold = -150;
         }
         else if(dir == 1)
         {
            movingFish.get(Motion).velocity.x = spd;
            TweenUtils.globalTo(this,movingSpat,1,{"rotation":0},"fishMove",0);
            thresh = new Threshold("x",">");
            movingSpat.scaleY = -1;
            thresh.threshold = 2400;
         }
         else if(dir == 2)
         {
            movingFish.get(Motion).velocity.y = spd;
            TweenUtils.globalTo(this,movingSpat,1,{"rotation":90},"fishMove",0);
            thresh = new Threshold("y",">");
            thresh.threshold = 2400;
         }
         else if(dir == 3)
         {
            movingFish.get(Motion).velocity.x = -spd;
            TweenUtils.globalTo(this,movingSpat,1,{"rotation":180},"fishMove",0);
            movingSpat.scaleY = 1;
            thresh = new Threshold("x","<");
            thresh.threshold = -150;
         }
         movingFish.add(new Sleep(false,true));
         thresh.entered.addOnce(resetFish);
         thresh.entered.addOnce(camToSub);
         movingFish.add(thresh);
         entityToFront(movingFish);
      }
      
      private function entityToFront(ent:Entity) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(0.3,1,Command.create(ent.get(Display).moveToFront)));
      }
      
      private function replacefish(... p) : void
      {
         var pos:Point = EntityUtils.getPosition(movingFish);
         EntityUtils.position(tankFish,pos.x,pos.y);
         tankFish.get(Display).moveToBack();
         tankFish.get(Timeline).gotoAndStop("big");
         fishInTank = true;
         resetFish();
         SceneUtil.setCameraTarget(this,tankFish);
         SceneUtil.addTimedEvent(this,new TimedEvent(6,1,camToSub));
      }
      
      private function spinFish(... p) : void
      {
         movingFish.get(Motion).rotationVelocity = 80;
      }
      
      private function resetFish(... p) : void
      {
         MotionUtils.zeroMotion(movingFish);
         var movingSpat:Spatial = movingFish.get(Spatial);
         movingSpat.scaleY = 1;
         movingSpat.rotation = 180;
         movingFish.get(Timeline).gotoAndPlay("goSmall");
         var inter:SceneInteraction = goButton.get(SceneInteraction);
         inter.reached.addOnce(pushButton);
         EntityUtils.position(movingFish,2300,506);
         TweenUtils.globalTo(this,movingSpat,2,{"x":2100},"fishMove",0);
         Display(movingFish.get(Display)).moveToBack();
      }
      
      private function rotatePipe(player:Entity, pipe:Entity) : void
      {
         var motion:Motion = null;
         var rotationtarget:Number = NaN;
         if(!fishMoving && !pipeRotating)
         {
            pipeRotating = true;
            motion = pipe.get(Motion);
            rotationtarget = motion.rotation + 90;
            TweenUtils.globalTo(this,motion,0.4,{
               "rotation":rotationtarget,
               "onComplete":Command.create(completeRotate,pipe)
            },"pipeSpin");
            shellApi.triggerEvent("rotatePipe");
         }
      }
      
      private function completeRotate(pipe:Entity) : void
      {
         pipeRotating = false;
         var link:Pipe = pipe.get(Pipe);
         link.rotatePipeTick();
         shellApi.triggerEvent("pipeStop");
      }
      
      private function handleFilmed(glyph:Entity) : void
      {
         var id:String = glyph.get(Id).id;
         var filmable:Filmable = glyph.get(Filmable);
         if(id == "glyph_1")
         {
            handleFilmStates(filmable,"glyph_" + 4);
         }
      }
      
      private function handleFilmStates(filmable:Filmable, sucessEvent:String) : void
      {
         var camMessage:String = "alreadyFilmed";
         if(!shellApi.checkEvent(sucessEvent))
         {
            switch(filmable.state)
            {
               case "film_range":
                  camMessage = "filmTooFar";
                  break;
               case "film_block":
                  camMessage = "failedFilm";
                  break;
               case "film_start":
                  camMessage = "startFilm";
                  break;
               case "film_stop":
                  camMessage = "failedFilm";
                  break;
               case "film_complete":
                  camMessage = "sucessFilm";
                  logFish(sucessEvent);
                  break;
               default:
                  trace("invalid state: " + filmable.state);
            }
         }
         if(!messagePlaying)
         {
            playMessage(camMessage,messageClosed);
            messagePlaying = true;
         }
         else
         {
            nextComment = Command.create(playMessage,camMessage,messageClosed);
         }
      }
      
      private function messageClosed() : void
      {
         messagePlaying = false;
         if(Boolean(nextComment))
         {
            nextComment();
            nextComment = null;
         }
      }
      
      private function addFishEntity(name:String) : Entity
      {
         var nfish:Entity = EntityUtils.createMovingEntity(this,_hitContainer[name]);
         nfish = TimelineUtils.convertClip(_hitContainer[name],this,nfish,null,false);
         nfish.add(new Id(name));
         var rot:RotateToVelocity = new RotateToVelocity(0,0.7);
         rot.mirrorHorizontal = true;
         rot.originY = nfish.get(Spatial).scaleY;
         rot.originX = nfish.get(Spatial).scaleX;
         nfish.add(rot);
         nfish.get(Display).moveToBack();
         MotionUtils.addWaveMotion(nfish,new WaveMotionData("y",6,0.1),this);
         return nfish;
      }
   }
}

