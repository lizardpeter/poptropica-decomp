package game.scenes.deepDive1.reef
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import fl.motion.easing.Quadratic;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.Timer;
   import game.components.entity.Sleep;
   import game.components.hit.Mover;
   import game.components.hit.Zone;
   import game.components.motion.Proximity;
   import game.components.motion.RotateControl;
   import game.components.motion.RotateToVelocity;
   import game.components.motion.TargetSpatial;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scenes.deepDive1.DeepDive1Events;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive1.shared.components.CuttleFishTarget;
   import game.scenes.deepDive1.shared.components.Filmable;
   import game.scenes.deepDive1.shared.components.Fish;
   import game.scenes.deepDive1.shared.components.FishPath;
   import game.scenes.deepDive1.shared.components.Geyser;
   import game.scenes.deepDive1.shared.components.SubCamera;
   import game.scenes.deepDive1.shared.creators.BubblesCreator;
   import game.scenes.deepDive1.shared.creators.GeyserCreator;
   import game.scenes.deepDive1.shared.data.BubbleGraphics;
   import game.scenes.deepDive1.shared.data.FishData;
   import game.scenes.deepDive1.shared.data.FishPathData;
   import game.scenes.deepDive1.shared.data.OutsideControlled;
   import game.scenes.deepDive1.shared.data.SwimStyle;
   import game.scenes.deepDive1.shared.groups.SubGroup;
   import game.scenes.deepDive1.shared.systems.FishPathSystem;
   import game.systems.motion.ProximitySystem;
   import game.systems.motion.RotateToVelocitySystem;
   import game.systems.motion.SwarmSystem;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class Reef extends SubScene
   {
      
      private var photoIndexCuttle:Array = [18];
      
      private var photoIndexStoneFish:Array = [20];
      
      private var photoIndexBarrel:Array = [3];
      
      private var rotationGuide:Array = [0,0,180,-180,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0];
      
      private var barrelEye:Entity;
      
      private var stoneFish:Entity;
      
      private var hydroMedusa:Entity;
      
      private var barreleyePath:FishPath;
      
      private var stoneFishPath:FishPath;
      
      private var _commentToggle:Boolean = false;
      
      private var _bubbles:Entity;
      
      private var cuttleFishArray:Vector.<Entity>;
      
      private var cuttleFishTargets:Vector.<Entity>;
      
      private var stoneFishHidden:Boolean = true;
      
      private var barrelMoveDelay:TimedEvent;
      
      private var rightJetHits:Mover;
      
      private var upJetHits:Mover;
      
      public function Reef()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive1/reef/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         _events = DeepDive1Events(events);
         shellApi.eventTriggered.add(handleEvents);
         super.addSystem(new FishPathSystem(),10);
         super.addSystem(new RotateToVelocitySystem(),10);
         super.addSystem(new ProximitySystem());
         if(PerformanceUtils.qualityLevel >= 60)
         {
            setupBgFish();
         }
         else
         {
            removeEntity(getEntityById("fishBackdrop"));
         }
         if(PerformanceUtils.qualityLevel >= 60)
         {
            super.addLight(super.shellApi.player,450,0.45,true,false,51,51);
         }
         if(PlatformUtils.isDesktop && PerformanceUtils.qualityLevel >= 60)
         {
            setupBubbles();
         }
         setupWayPoints();
         setupCuttleFishPuzzle();
         setupStoneFish();
         setupBarrelEyePuzzle();
         setupHyromedusa();
         if(shellApi.checkEvent("captured_all_fish") && !shellApi.checkEvent("saw_hydromedusa"))
         {
            startHydroMedusaSeq();
         }
         var subCamera:SubCamera = super.shellApi.player.get(SubCamera);
         subCamera.angle = 120;
         subCamera.distanceMax = 400;
         subCamera.distanceMin = 0;
         super.loaded();
      }
      
      private function setupHyromedusa() : void
      {
         hydroMedusa = addFishEntity("hydroMedusa");
         hydroMedusa.add(setupFishPath(hydroMedusa,200,4,5,null,null));
         hydroMedusa.add(new Sleep(true,true));
      }
      
      private function handleEvents(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "captured_all_fish")
         {
            startHydroMedusaSeq();
         }
      }
      
      private function startHydroMedusaSeq() : void
      {
         if(!shellApi.checkEvent("saw_hydromedusa"))
         {
            lock();
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,medusaMessage));
         }
      }
      
      private function medusaMessage() : void
      {
         hydroMedusa.add(new Sleep(false,true));
         SceneUtil.setCameraTarget(this,hydroMedusa);
         super.playMessage("look_jellyfish",exitMedusa);
      }
      
      private function exitMedusa(... p) : void
      {
         var target:Point = EntityUtils.getPosition(getEntityById("nav5"));
         TweenUtils.entityTo(hydroMedusa,Spatial,5.5,{
            "x":target.x,
            "y":target.y,
            "rotation":33,
            "ease":Quadratic.easeInOut,
            "onComplete":Command.create(hideMedusa,hydroMedusa)
         },"jelly");
      }
      
      private function hideMedusa(medusa:Entity) : void
      {
         lookAtPlayer(true);
         removeEntity(medusa);
         shellApi.triggerEvent("saw_hydromedusa",true);
      }
      
      private function setupStoneFish() : void
      {
         stoneFish = addFishEntity("stoneFish");
         addEyes(stoneFish,EntityUtils.getDisplay(stoneFish).displayObject["pupil"]);
         stoneFishPath = setupFishPath(stoneFish,200,19,20,photoIndexStoneFish,new SwimStyle());
         stoneFish.add(stoneFishPath);
         stoneFish.remove(RotateToVelocity);
         var prox:Proximity = new Proximity(400,shellApi.player.get(Spatial));
         prox.entered.add(hideStonefish);
         stoneFish.add(prox);
         var hidingZone:Entity = getEntityById("hiddenZone");
         Zone(hidingZone.get(Zone)).entered.add(hideSub);
         Zone(hidingZone.get(Zone)).exitted.add(hideStonefish);
         stoneFish.add(new Tween());
      }
      
      private function hideSub(... p) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(3.5,1,showStonefish),"stonefishTimer");
      }
      
      private function showStonefish(... p) : void
      {
         var targ:Point = null;
         if(stoneFishHidden)
         {
            stoneFishPath.getCurrentData().swimStyle.advanceTo(1,true);
            targ = stoneFishPath.getCurrentData().targetPosition;
            Tween(stoneFish.get(Tween)).killAll();
            TweenUtils.entityTo(stoneFish,Spatial,3,{
               "x":targ.x,
               "y":targ.y
            },"moveStoneFish",0);
            stoneFishHidden = false;
            shellApi.triggerEvent("fishMoveSound");
         }
      }
      
      private function hideStonefish(... p) : void
      {
         var timer:Timer = SceneUtil.getTimer(this,"stonefishTimer");
         if(timer && timer.timedEvents.length > 0)
         {
            for each(var i:TimedEvent in timer.timedEvents)
            {
               i.stop();
            }
         }
         stoneFishPath.getCurrentData().swimStyle.advanceTo(0,true);
         var targ:Point = stoneFishPath.getCurrentData().targetPosition;
         Tween(stoneFish.get(Tween)).killAll();
         TweenUtils.entityTo(stoneFish,Spatial,1,{
            "x":targ.x,
            "y":targ.y
         },"moveStoneFish",0);
         if(!stoneFishHidden)
         {
            shellApi.triggerEvent("fishMoveSound");
         }
         stoneFishHidden = true;
      }
      
      private function setupBarrelEyePuzzle() : void
      {
         var i:int = 0;
         var fishJet:Entity = null;
         var interactiveJet:Entity = null;
         var jetzone:Zone = null;
         var inter:Interaction = null;
         var sceneInter:SceneInteraction = null;
         var right:Entity = getEntityById("airRight");
         var up:Entity = getEntityById("airUp");
         rightJetHits = right.get(Mover);
         upJetHits = up.get(Mover);
         barrelEye = addFishEntity("barrelEye");
         addEyes(barrelEye,EntityUtils.getDisplay(barrelEye).displayObject["eye"]);
         if(!shellApi.checkEvent("barreleye_captured"))
         {
            barreleyePath = setupFishPath(barrelEye,400,0,3,photoIndexBarrel,new OutsideControlled());
         }
         else
         {
            barreleyePath = setupFishPath(barrelEye,400,3,3,photoIndexBarrel,new OutsideControlled());
         }
         barrelEye.add(barreleyePath);
         var bubbleBitmapData:BitmapData = BitmapUtils.createBitmapData(_hitContainer["bubbleA"]);
         for(i = 0; i < 3; )
         {
            fishJet = EntityUtils.createSpatialEntity(this,_hitContainer["jetInt" + i]);
            GeyserCreator.create(fishJet,_hitContainer["jetInt" + i]["bubblePt"],bubbleBitmapData,this,false);
            interactiveJet = getEntityById("jetInteraction" + i);
            GeyserCreator.create(interactiveJet,_hitContainer["jetInteraction" + i]["bubblePt"],bubbleBitmapData,this,true);
            if(PlatformUtils.isMobileOS)
            {
               this.convertContainer(_hitContainer["jetInteraction" + i]);
               this.convertContainer(_hitContainer["jetInt" + i]);
            }
            jetzone = getEntityById("jetZone" + i).get(Zone);
            jetzone.exitted.add(Command.create(openJet,fishJet,interactiveJet));
            inter = interactiveJet.get(Interaction);
            sceneInter = interactiveJet.get(SceneInteraction);
            sceneInter.minTargetDelta.x = 20;
            sceneInter.minTargetDelta.y = 20;
            inter.click.add(killCollider);
            if(i != 2)
            {
               sceneInter.offsetX += Spatial(shellApi.player.get(Spatial)).width / 4;
            }
            else
            {
               sceneInter.offsetY -= Spatial(shellApi.player.get(Spatial)).height / 4;
            }
            sceneInter.reached.add(Command.create(barreLjetReached,fishJet,barrelEye));
            i++;
         }
      }
      
      private function barreLjetReached(player:Entity, blockedJet:Entity, fishJet:Entity, fish:Entity) : void
      {
         blockJet(blockedJet,fishJet,fish);
         moveFishTest(blockedJet,fishJet,fish);
         blockedJet.get(Timeline).gotoAndPlay("start");
         fishJet.get(Timeline).gotoAndPlay("start");
         Timeline(fishJet.get(Timeline)).handleLabel("startEnd",Command.create(fireJet,fishJet));
         var barrelEyeInter:Entity = getEntityById("barrelEyeInteraction");
         if(barrelEyeInter)
         {
            Interaction(barrelEyeInter.get(Interaction)).removeAll();
            removeEntity(barrelEyeInter,true);
         }
         lock();
      }
      
      private function killCollider(... p) : void
      {
         var right:Entity = getEntityById("airRight");
         var up:Entity = getEntityById("airUp");
         if(!rightJetHits)
         {
            rightJetHits = right.get(Mover);
         }
         if(!upJetHits)
         {
            upJetHits = up.get(Mover);
         }
         right.remove(Mover);
         up.remove(Mover);
      }
      
      private function delayRestore(fish:Entity, jet:Entity) : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(3.5,1,Command.create(restoreCollider,fish,jet)));
      }
      
      private function restoreCollider(fish:Entity, jet:Entity) : void
      {
         var right:Entity = getEntityById("airRight");
         var up:Entity = getEntityById("airUp");
         right.add(rightJetHits);
         up.add(upJetHits);
         fireJet(jet);
      }
      
      private function cameraFollowFish(fish:Entity = null, duration:Number = 0) : void
      {
         SceneUtil.setCameraTarget(this,fish,false,0.05);
         if(duration > 0)
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(duration,1,lookAtPlayer));
         }
      }
      
      private function lookAtPlayer(deLock:Boolean = true) : void
      {
         unlock();
         SceneUtil.setCameraTarget(this,shellApi.player,false,0.05);
      }
      
      private function openJet(z:String, zz:String, remoteJet:Entity, blockedJet:Entity) : void
      {
         var blockedGeyser:Geyser = blockedJet.get(Geyser);
         var fishGeyser:Geyser = remoteJet.get(Geyser);
         if(!blockedGeyser.on)
         {
            blockedGeyser.on = true;
            blockedGeyser.turnOn();
            fishGeyser.turnOff();
            delayRestore(null,blockedJet);
         }
         AudioUtils.stop(this,"effects/LavaSurf_01_L.mp3","jet");
      }
      
      private function blockJet(blockedJet:Entity, remoteJet:Entity, fish:Entity) : void
      {
         var blockedGeyser:Geyser = blockedJet.get(Geyser);
         if(blockedGeyser.on)
         {
            blockedGeyser.on = false;
            blockedGeyser.turnOff();
            AudioUtils.play(this,"effects/LavaSurf_01_L.mp3",3,true,["fade"],"jet");
         }
      }
      
      private function moveFishTest(blockedJet:Entity, fishJet:Entity, fish:Entity) : void
      {
         var fishClip:MovieClip = fish.get(Display).displayObject;
         var jetClip:MovieClip = fishJet.get(Display).displayObject;
         if(jetClip.hitTestObject(fishClip))
         {
            if(barrelMoveDelay)
            {
               barrelMoveDelay.stop();
            }
            barrelMoveDelay = SceneUtil.addTimedEvent(this,new TimedEvent(1.8,1,Command.create(moveBarrelEye,fishJet,blockedJet)));
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,unlock));
            delayRestore(null,blockedJet);
         }
      }
      
      private function fireJet(jet:Entity) : void
      {
         var geyser:Geyser = jet.get(Geyser);
         geyser.turnOn();
         Timeline(jet.get(Timeline)).gotoAndPlay("turnOn");
         var str:String = Id(jet.get(Id)).id.substring(0,6);
         if(str == "jetInt")
         {
            shellApi.triggerEvent("jetBlockSound");
         }
      }
      
      private function moveBarrelEye(remoteJet:Entity, blockedJet:Entity) : void
      {
         var pathdata:FishPathData = barreleyePath.getCurrentData();
         barreleyePath.pathTargetReached.addOnce(Command.create(delayRestore,blockedJet));
         pathdata.swimStyle.advanceTo(barreleyePath.currentIndex + 1);
         cameraFollowFish(barrelEye,3);
         shellApi.triggerEvent("fishMoveSound");
      }
      
      private function setupWayPoints(hideNavs:Boolean = true) : void
      {
         var i:int = 0;
         var targ:Entity = null;
         for(i = 0; i <= 20; )
         {
            targ = EntityUtils.createSpatialEntity(this,_hitContainer["nav" + i]);
            targ.add(new Id("nav" + i));
            targ.get(Display).visible = !hideNavs;
            i++;
         }
      }
      
      private function setupCuttleFishPuzzle() : void
      {
         var i:int = 0;
         var fish:Entity = null;
         var path:FishPath = null;
         var prox:Proximity = null;
         cuttleFishTargets = new Vector.<Entity>();
         var nav1:Entity = getEntityById("nav14");
         var nav2:Entity = getEntityById("nav15");
         var nav3:Entity = getEntityById("nav16");
         var nav4:Entity = getEntityById("nav17");
         var nav5:Entity = getEntityById("nav18");
         nav1.add(new CuttleFishTarget([nav2,nav3]));
         nav2.add(new CuttleFishTarget([nav1,nav3,nav4,nav5]));
         nav3.add(new CuttleFishTarget([nav1,nav2,nav4]));
         nav4.add(new CuttleFishTarget([nav2,nav3,nav5]));
         nav5.add(new CuttleFishTarget([nav4,nav2]));
         cuttleFishTargets.push(nav1,nav2,nav3,nav4,nav5);
         cuttleFishArray = new Vector.<Entity>();
         for(i = 0; i < 4; )
         {
            fish = addFishEntity("cuttlefish" + i);
            addEyes(fish,EntityUtils.getDisplay(fish).displayObject["pupil"]);
            cuttleFishArray.push(fish);
            if(i == 0)
            {
               path = setupFishPath(fish,400,14,18,photoIndexCuttle,new OutsideControlled());
               path.currentIndex = i;
               cuttleFishTargets[i].get(CuttleFishTarget).occupant = fish;
            }
            else
            {
               path = setupFishPath(fish,400,14,18,null,new OutsideControlled());
               path.currentIndex = i + 1;
               cuttleFishTargets[i + 1].get(CuttleFishTarget).occupant = fish;
            }
            path.idleLabel = path.movingLabel = "idle";
            fish.add(path);
            prox = new Proximity(400,shellApi.player.get(Spatial));
            prox.entered.add(spookCuttleFish);
            fish.add(prox);
            fish.get(Timeline).gotoAndPlay(path.idleLabel);
            i++;
         }
      }
      
      private function spookCuttleFish(fish:Entity) : void
      {
         var i:int = 0;
         var nav:Entity = null;
         var navTarg:CuttleFishTarget = null;
         var owningFish:Entity = null;
         var opening:Entity = null;
         var openingTarg:CuttleFishTarget = null;
         for(i = 0; i < cuttleFishTargets.length; )
         {
            nav = cuttleFishTargets[i];
            navTarg = nav.get(CuttleFishTarget);
            owningFish = navTarg.occupant;
            if(owningFish == fish)
            {
               opening = navTarg.findOpening();
               if(opening)
               {
                  openingTarg = opening.get(CuttleFishTarget);
                  openingTarg.occupant = fish;
                  fish.get(FishPath).getCurrentData().swimStyle.advanceTo(cuttleFishTargets.indexOf(opening));
                  navTarg.occupant = null;
                  shellApi.triggerEvent("squidMoveSound");
                  break;
               }
            }
            i++;
         }
      }
      
      private function addFishEntity(name:String) : Entity
      {
         var clip:MovieClip = _hitContainer[name];
         if(!PlatformUtils.isDesktop)
         {
            this.convertContainer(clip);
         }
         var fish:Entity = EntityUtils.createMovingEntity(this,clip);
         fish = TimelineUtils.convertClip(clip,this,fish);
         TimelineUtils.convertAllClips(clip,fish,this);
         fish.add(new Id(name));
         var rot:RotateToVelocity = new RotateToVelocity(0,0.7);
         rot.mirrorHorizontal = true;
         rot.originY = fish.get(Spatial).scaleY;
         rot.originX = fish.get(Spatial).scaleX;
         fish.add(rot);
         MotionUtils.addWaveMotion(fish,new WaveMotionData("y",7,0.1),this);
         var id:String = String(fish.get(Id).id).toLowerCase();
         if(id == "cuttlefish0")
         {
            id = "cuttlefish";
         }
         var isCaptured:Boolean = shellApi.checkEvent(id + "_captured");
         super.makeFilmable(fish,onFishFilmed,250,4.5,false,true,isCaptured);
         return fish;
      }
      
      private function onFishFilmed(fish:Entity) : void
      {
         var id:String = fish.get(Id).id;
         var filmable:Filmable = fish.get(Filmable);
         if(id == "cuttlefish0")
         {
            handleFilmStates(fish,filmable,"cuttlefish_captured");
         }
         else if(id == "stoneFish")
         {
            handleFilmStates(fish,filmable,"stonefish_captured");
         }
         else if(id == "barrelEye")
         {
            handleFilmStates(fish,filmable,"barreleye_captured");
         }
         else
         {
            super.playMessage("fishNotNeeded");
         }
      }
      
      private function handleFilmStates(fish:Entity, filmable:Filmable, sucessEvent:String) : void
      {
         var fishId:String = fish.get(Id).id;
         if(fishId == "cuttlefish0")
         {
            fishId = "cuttleFish";
         }
         if(!shellApi.checkEvent(sucessEvent))
         {
            switch(filmable.state)
            {
               case "film_range":
                  break;
               case "film_block":
                  if(filmable.hasIntro)
                  {
                     filmable.hasIntro = false;
                     this.lock();
                     this.cameraFollowFish(fish);
                     super.playMessage(fishId + "Intro",lookAtPlayer);
                  }
                  else
                  {
                     if(_commentToggle)
                     {
                        super.playMessage(fishId + "Blocked1");
                     }
                     else
                     {
                        super.playMessage(fishId + "Blocked2");
                     }
                     _commentToggle = !_commentToggle;
                  }
                  break;
               case "film_start":
                  super.playMessage("filmStart");
                  break;
               case "film_stop":
                  super.playMessage("filmStop");
                  break;
               case "film_complete":
                  SceneUtil.addTimedEvent(this,new TimedEvent(0.3,1,Command.create(super.playMessage,"filmComplete")));
                  shellApi.completeEvent(sucessEvent);
                  logFish(fishId.toLowerCase());
                  break;
               default:
                  trace("invalid state: " + filmable.state);
            }
         }
         else
         {
            super.playMessage("fishAlreadyCaptured");
         }
      }
      
      private function setupFishPath(fish:Entity, swimSpeed:Number = 200, startIndex:int = 0, endIndex:int = 1, filmableIndeces:Array = null, swimStyle:SwimStyle = null) : FishPath
      {
         var i:int = 0;
         var targ:Entity = null;
         var pathData:FishPathData = null;
         var path:FishPath = new FishPath();
         for(i = startIndex; i <= endIndex; )
         {
            targ = getEntityById("nav" + i);
            pathData = new FishPathData(EntityUtils.getPosition(targ),swimSpeed,rotationGuide[i],3,false,null,new SwimStyle());
            if(swimStyle)
            {
               pathData.swimStyle = swimStyle;
            }
            if(filmableIndeces)
            {
               if(filmableIndeces.indexOf(i) > -1)
               {
                  pathData.filmable = true;
               }
            }
            path.data.push(pathData);
            i++;
         }
         return path;
      }
      
      private function addEyes(fish:Entity, pupilMC:MovieClip) : void
      {
         var pupil:Entity = new Entity();
         pupil.add(new Spatial(pupilMC.x,pupilMC.y));
         pupil.add(new Display(pupilMC));
         pupil.add(new Id("playerEye"));
         pupil.add(new TargetSpatial(this.shellApi.inputEntity.get(Spatial)));
         var rotateControl:RotateControl = new RotateControl();
         rotateControl.origin = fish.get(Spatial);
         rotateControl.targetInLocal = true;
         rotateControl.ease = 0.3;
         rotateControl.syncHorizontalFlipping = true;
         pupil.add(rotateControl);
         EntityUtils.addParentChild(pupil,fish);
         this.addEntity(pupil);
      }
      
      private function lock(... p) : void
      {
         SceneUtil.lockInput(this,true,true);
      }
      
      private function unlock(... p) : void
      {
         SceneUtil.lockInput(this,false,false);
      }
      
      private function setupBgFish() : void
      {
         var fishcontainer:DisplayObjectContainer = EntityUtils.getDisplayObject(getEntityById("fishBackdrop"));
         fishcontainer.mouseEnabled = false;
         fishcontainer.mouseChildren = false;
         var fishAsset:String = "scenes/deepDive1/shared/fish/miniFish.swf";
         var group:SubGroup = super.getGroupById("subGroup") as SubGroup;
         var fishData:FishData = new FishData();
         fishData.asset = fishAsset;
         fishData.type = "sil";
         fishData.minVelocity = 50;
         fishData.maxVelocity = 200;
         fishData.targetOffset = 50;
         fishData.friction = 100;
         fishData.component = Fish;
         super.addSpawnFish(fishcontainer);
         super.fishCreator.createOffscreenSpawn("sil",fishData,this,6,0.5,super.shellApi.camera.target);
      }
      
      private function setupBubbles() : void
      {
         BubbleGraphics.BUBBLE_1 = super._hitContainer["bubble1"];
         BubbleGraphics.BUBBLE_2 = super._hitContainer["bubble2"];
         BubbleGraphics.BUBBLE_3 = super._hitContainer["bubble3"];
         var bubbleCreator:BubblesCreator = new BubblesCreator(this,super.shellApi.player,super._hitContainer["bubblesHolder"]);
         _bubbles = bubbleCreator.CreateBubbleField(60,super._hitContainer.width,super._hitContainer.height,false);
      }
      
      private function fishLoaded(entity:Entity) : void
      {
         this.addSystem(new SwarmSystem(),2);
      }
   }
}

