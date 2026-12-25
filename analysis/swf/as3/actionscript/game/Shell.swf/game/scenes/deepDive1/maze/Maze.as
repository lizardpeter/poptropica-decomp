package game.scenes.deepDive1.maze
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Cubic;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Sleep;
   import game.components.hit.Mover;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionTarget;
   import game.components.motion.RotateControl;
   import game.components.motion.Swarmer;
   import game.components.motion.TargetSpatial;
   import game.components.timeline.Timeline;
   import game.creators.scene.HitCreator;
   import game.data.display.BitmapWrapper;
   import game.data.scene.hit.HazardHitData;
   import game.data.scene.hit.MoverHitData;
   import game.scene.template.CharacterGroup;
   import game.scenes.deepDive1.DeepDive1Events;
   import game.scenes.deepDive1.maze.components.FoodFish;
   import game.scenes.deepDive1.maze.components.MazeFish;
   import game.scenes.deepDive1.maze.components.UrchinHazards;
   import game.scenes.deepDive1.maze.systems.MazeFishSystem;
   import game.scenes.deepDive1.maze.systems.UrchinHazardsSystem;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive1.shared.components.Angler;
   import game.scenes.deepDive1.shared.components.Filmable;
   import game.scenes.deepDive1.shared.components.Geyser;
   import game.scenes.deepDive1.shared.components.SubCamera;
   import game.scenes.deepDive1.shared.creators.BubblesCreator;
   import game.scenes.deepDive1.shared.creators.GeyserCreator;
   import game.scenes.deepDive1.shared.data.BubbleGraphics;
   import game.scenes.deepDive1.shared.fishStates.Angler.AnglerEatIdleState;
   import game.scenes.deepDive1.shared.fishStates.Angler.AnglerEatState;
   import game.scenes.deepDive1.shared.fishStates.Angler.AnglerIdleState;
   import game.scenes.deepDive1.shared.fishStates.Angler.AnglerRetreatState;
   import game.scenes.deepDive1.shared.fishStates.Angler.AnglerSwimState;
   import game.scenes.deepDive1.shared.groups.SubGroup;
   import game.systems.hit.HazardHitSystem;
   import game.systems.motion.SwarmSystem;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Maze extends SubScene
   {
      
      private var _bubbles:Entity;
      
      private var _schoolFish:Vector.<Entity> = new Vector.<Entity>();
      
      private var _swarmer:Swarmer;
      
      private var _feedSwarmer:Swarmer;
      
      private var _feedSwarmEntity:Entity;
      
      private var _mazeFishManager:Entity;
      
      private var _angler:Entity;
      
      private var _anglerInteracted:Boolean = false;
      
      private var _anglerHiding:Boolean = false;
      
      private var _feedGuide:Entity;
      
      private var _hazardManager:Entity;
      
      private var _filming:Boolean = false;
      
      private var _playedHideMessage:Boolean = false;
      
      private var _filmSuccessful:Boolean = false;
      
      private var _mazeUrchinManager:Entity;
      
      private var _numFishCollected:int;
      
      private var _fedAngler:Boolean;
      
      public function Maze()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive1/maze/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         _events = DeepDive1Events(events);
         super.loaded();
         schoolFish();
         setupUrchins();
         setupJets();
         if(PlatformUtils.isDesktop && PerformanceUtils.qualityLevel >= 60)
         {
            setupBubbles();
         }
         setupZones();
         if(!super.shellApi.checkEvent("angler_captured"))
         {
            super.playMessage("anglerScene");
         }
         if(PerformanceUtils.qualityLevel >= 60)
         {
            super.addLight(super.shellApi.player,400,0.4,true,true,51,51);
         }
      }
      
      private function initSounds() : void
      {
      }
      
      private function setupJets() : void
      {
         var c:int = 0;
         var clip:MovieClip = null;
         var jetEntity:Entity = null;
         var geyser:Geyser = null;
         var timeline:Timeline = null;
         var moverHitData:MoverHitData = null;
         var entity:Entity = null;
         var audio:Audio = null;
         var hitCreator:HitCreator = new HitCreator();
         var bubbleBitmapData:BitmapData = BitmapUtils.createBitmapData(_hitContainer["bubbleA"]);
         for(c = 0; c < 5; )
         {
            clip = this._hitContainer["jet" + c];
            if(PlatformUtils.isMobileOS)
            {
               this.convertContainer(clip);
            }
            jetEntity = TimelineUtils.convertClip(clip,this);
            jetEntity.add(new Spatial(clip.x,clip.y));
            GeyserCreator.create(jetEntity,clip["bubblePt"],bubbleBitmapData,this,false,true);
            geyser = jetEntity.get(Geyser);
            geyser.turnOn();
            timeline = jetEntity.get(Timeline);
            timeline.handleLabel("turnOn",Command.create(turnOnGeyser,jetEntity),false);
            timeline.handleLabel("turnOff",Command.create(turnOffGeyser,jetEntity),false);
            moverHitData = new MoverHitData();
            switch(c)
            {
               case 0:
                  moverHitData.acceleration = new Point(1500,0);
                  break;
               case 1:
                  moverHitData.acceleration = new Point(0,-1500);
                  break;
               case 2:
                  moverHitData.acceleration = new Point(0,-1500);
                  break;
               case 3:
                  moverHitData.acceleration = new Point(1500,0);
                  break;
               case 4:
                  moverHitData.acceleration = new Point(-1500,0);
            }
            entity = new Entity();
            audio = new Audio();
            audio.play("effects/bubbles_02_loop.mp3",true,["position","music"]);
            entity.add(audio);
            entity.add(Spatial(jetEntity.get(Spatial)));
            entity.add(new AudioRange(480,0.01,1.3,Quad.easeIn));
            entity.add(new Id("soundSource"));
            super.addEntity(entity);
            geyser.geyserHit = hitCreator.createHit(super._hitContainer["jetHit" + c],"mover",moverHitData,this);
            geyser.mover = geyser.geyserHit.get(Mover);
            turnOffGeyser(jetEntity);
            c++;
         }
      }
      
      private function turnOnGeyser($jetEntity:Entity) : void
      {
         var geyser:Geyser = $jetEntity.get(Geyser);
         geyser.shutOn();
         if(geyser.mover)
         {
            geyser.geyserHit.add(geyser.mover);
         }
      }
      
      private function turnOffGeyser($jetEntity:Entity) : void
      {
         var geyser:Geyser = $jetEntity.get(Geyser);
         geyser.shutOff();
         if(geyser.mover)
         {
            geyser.mover = geyser.geyserHit.get(Mover);
            geyser.geyserHit.remove(Mover);
         }
      }
      
      private function setupZones() : void
      {
         var entity:Entity = super.getEntityById("zoneFeed");
         var zone:Zone = entity.get(Zone);
         zone.pointHit = true;
         zone.inside.add(handleZoneInside);
         zone.exitted.add(handleZoneExit);
      }
      
      private function setupUrchins() : void
      {
         var c:int = 0;
         var urchin:Entity = null;
         var bmw:BitmapWrapper = null;
         var group:SubGroup = super.getGroupById("subGroup") as SubGroup;
         var hitCreator:HitCreator = new HitCreator();
         var hazardHitData:HazardHitData = new HazardHitData();
         hazardHitData.knockBackCoolDown = 0.75;
         hazardHitData.knockBackVelocity = new Point(200,200);
         hazardHitData.velocityByHitAngle = true;
         _hazardManager = new Entity();
         var urchinHazards:UrchinHazards = new UrchinHazards();
         urchinHazards.player = super.shellApi.player;
         for(c = 1; c <= 10; )
         {
            super._hitContainer.setChildIndex(super._hitContainer["urchin" + c],super._hitContainer.numChildren - 1);
            urchin = new Entity();
            bmw = this.convertToBitmapSprite(Sprite(super._hitContainer["urchin" + c]).getChildAt(0),super._hitContainer["urchin" + c],true);
            bmw.bitmap.smoothing = true;
            urchin.add(new Display(super._hitContainer["urchin" + c]));
            urchin.add(new Spatial());
            urchinHazards.allUrchinHazards.push(urchin);
            hitCreator.makeHit(urchin,"hazard",hazardHitData);
            super.addEntity(urchin);
            c++;
         }
         _hazardManager.add(urchinHazards);
         super.addEntity(_hazardManager);
         super.addSystem(new HazardHitSystem(),14);
         super.addSystem(new UrchinHazardsSystem(this),14);
      }
      
      private function schoolFish() : void
      {
         _swarmer = new Swarmer();
         _swarmer.alignWeight = 8;
         _swarmer.separationWeight = 7;
         _swarmer.cohesionWeight = 5;
         _swarmer.wanderWeight = 3;
         _swarmer.tetherWeight = 10;
         _swarmer.followWeight = 10;
         _swarmer.followTarget = new FollowTarget(shellApi.player.get(Spatial));
         var group:SubGroup = super.getGroupById("subGroup") as SubGroup;
         var fishAsset:String = "scenes/deepDive1/shared/fish/schoolFish.swf";
         loadSchoolFish(6,400,new Point(Spatial(super.shellApi.player.get(Spatial)).x,Spatial(super.shellApi.player.get(Spatial)).y),fishAsset,_swarmer,formatFish);
         _feedSwarmEntity = new Entity();
         _feedSwarmEntity.add(new Display(super._hitContainer["feedSwarmPoint"]));
         _feedSwarmEntity.add(new Spatial());
         _feedSwarmer = new Swarmer();
         _feedSwarmer.alignWeight = 8;
         _feedSwarmer.separationWeight = 7;
         _feedSwarmer.cohesionWeight = 5;
         _feedSwarmer.wanderWeight = 3;
         _feedSwarmer.tetherWeight = 4;
         _feedSwarmer.followWeight = 6;
         _feedSwarmer.followTarget = new FollowTarget(new Spatial(1750,1350));
      }
      
      private function formatFish(entities:Vector.<Entity>) : void
      {
         var c:uint = 0;
         var fish:Entity = null;
         var spatial:Spatial = null;
         var motion:Motion = null;
         var foodFish:FoodFish = null;
         var tween:Tween = null;
         var bitmap:Bitmap = null;
         _schoolFish = entities;
         this.addSystem(new SwarmSystem(),2);
         for(c = 0; c < _schoolFish.length; )
         {
            fish = _schoolFish[c];
            spatial = fish.get(Spatial);
            motion = fish.get(Motion);
            foodFish = new FoodFish();
            fish.add(foodFish);
            fish.remove(Swarmer);
            motion.velocity = new Point(0,0);
            spatial.x = super._hitContainer["lfish" + (c + 1)].x;
            spatial.y = super._hitContainer["lfish" + (c + 1)].y;
            foodFish.entity = fish;
            foodFish.originPoint = new Point(spatial.x,spatial.y);
            foodFish.originRotation = spatial.rotation;
            foodFish.originSpatial = new Spatial(super._hitContainer["lfish" + (c + 1)].x,super._hitContainer["lfish" + (c + 1)].y);
            foodFish.swarmer = _swarmer;
            foodFish.returnToOrigin();
            tween = fish.get(Tween);
            bitmap = Sprite(Display(fish.get(Display)).displayObject).getChildAt(0) as Bitmap;
            tween.to(bitmap,0.3,{
               "width":30,
               "height":18,
               "yoyo":true,
               "repeat":-1
            });
            super._hitContainer["lfish" + (c + 1)].visible = false;
            c++;
         }
         _mazeFishManager = new Entity();
         var mazeFish:MazeFish = new MazeFish();
         mazeFish.mazeFish = _schoolFish;
         _mazeFishManager.add(mazeFish);
         this.addEntity(_mazeFishManager);
         this.addSystem(new MazeFishSystem(this));
         var clip:MovieClip = _hitContainer["angler"];
         DisplayUtils.moveToTop(clip);
         _angler = createAnglerFish(clip,clip["fish"]["pupil"]);
      }
      
      private function createAnglerFish(mc:MovieClip, pupilMC:MovieClip) : Entity
      {
         if(PlatformUtils.isMobileOS)
         {
            this.convertContainer(mc);
         }
         var angler:Entity = EntityUtils.createSpatialEntity(this,mc,_hitContainer);
         TimelineUtils.convertAllClips(mc,angler,this);
         var charGroup:CharacterGroup = this.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addTimelineFSM(angler,true,new <Class>[AnglerIdleState,AnglerEatIdleState,AnglerSwimState,AnglerRetreatState,AnglerEatState],"stand",false,true);
         angler.get(MotionTarget).targetSpatial = shellApi.player.get(Spatial);
         angler.get(MotionTarget).useSpatial = true;
         angler.get(Motion).maxVelocity = new Point(200,0);
         var anglerComp:Angler = new Angler(new Point(mc.x,mc.y),50,3,10,250);
         anglerComp.onEaten.add(onAnglerEaten);
         angler.add(anglerComp);
         angler.add(new Tween());
         var pupil:Entity = new Entity();
         pupil.add(new Spatial(pupilMC.x,pupilMC.y));
         pupil.add(new Display(pupilMC));
         pupil.add(new Id("playerEye"));
         pupil.add(new TargetSpatial(this.shellApi.inputEntity.get(Spatial)));
         var rotateControl:RotateControl = new RotateControl();
         rotateControl.origin = angler.get(Spatial);
         rotateControl.targetInLocal = true;
         rotateControl.ease = 0.3;
         pupil.add(rotateControl);
         EntityUtils.addParentChild(pupil,angler);
         this.addEntity(pupil);
         if(!super.shellApi.checkEvent("angler_captured"))
         {
            super.makeFilmable(angler,onAnglerStateChange,300,6);
            Interaction(angler.get(Interaction)).up.add(interactWithAngler);
         }
         var subCamera:SubCamera = super.shellApi.player.get(SubCamera);
         subCamera.angle = 120;
         subCamera.distanceMax = 500;
         subCamera.distanceMin = 0;
         return angler;
      }
      
      private function interactWithAngler($entity:Entity) : void
      {
         if(hasFish() && Boolean(Filmable(_angler.get(Filmable)).isFilmable))
         {
            super.playMessage("filmAngler");
            _filming = true;
         }
      }
      
      private function onAnglerEaten() : void
      {
         super.shellApi.triggerEvent("chomp");
         if(!hasFish())
         {
            FSMControl(_angler.get(FSMControl)).setState("retreat");
            if(!super.shellApi.checkEvent("angler_captured"))
            {
               Filmable(_angler.get(Filmable)).isFilmable = false;
            }
            _anglerInteracted = false;
            checkFilm();
         }
         else
         {
            FSMControl(_angler.get(FSMControl)).setState("eatIdle");
         }
      }
      
      private function handleZoneEntered(zoneId:String, characterId:String) : void
      {
         for each(var fish:Entity in _schoolFish)
         {
            if(FoodFish(fish.get(FoodFish)).state == "schooling")
            {
               fish.remove(Swarmer);
               fish.add(_feedSwarmer);
            }
         }
      }
      
      private function handleZoneInside(zoneId:String, characterId:String) : void
      {
         var filmable:Filmable = null;
         Angler(_angler.get(Angler)).inZone = true;
         if(hasFish() && !_anglerHiding)
         {
            feedAngler();
            if(!super.shellApi.checkEvent("angler_captured"))
            {
               filmable = _angler.get(Filmable);
               filmable.isFilmable = true;
            }
         }
         else if(!_anglerHiding && !anglerEating())
         {
            hideAngler();
            _anglerHiding = true;
         }
      }
      
      private function handleZoneExit(zoneId:String, characterId:String) : void
      {
         Angler(_angler.get(Angler)).inZone = false;
         if(!anglerEating())
         {
            Angler(_angler.get(Angler)).fishToEat = null;
         }
         if(_anglerHiding)
         {
            _anglerHiding = false;
         }
         resetAngler();
         _filming = false;
      }
      
      private function onAnglerStateChange(entity:Entity) : void
      {
         var filmable:Filmable = entity.get(Filmable);
         switch(filmable.state)
         {
            case "film_range":
            case "film_block":
            case "film_start":
            case "film_stop":
               break;
            case "film_complete":
               _filmSuccessful = true;
               filmable.stateSignal.remove(onAnglerStateChange);
               super.playMessage("filmAnglerSuccess");
               super.shellApi.completeEvent("angler_captured");
               super.logFish("anglerfish");
               _angler.remove(Filmable);
               Interaction(_angler.get(Interaction)).up.removeAll();
               break;
            default:
               trace("invalid state: " + filmable.state);
         }
      }
      
      public function pickupFish($fish:Entity) : void
      {
         super.shellApi.triggerEvent("getFish");
         $fish.add(_swarmer);
         $fish.remove(Sleep);
         Motion($fish.get(Motion)).pause = false;
         FoodFish($fish.get(FoodFish)).state = "schooling";
         _numFishCollected++;
      }
      
      public function loseAFish() : void
      {
         for each(var fish:Entity in _schoolFish)
         {
            if(FoodFish(fish.get(FoodFish)).state == "schooling")
            {
               FoodFish(fish.get(FoodFish)).returnToOrigin();
               break;
            }
         }
      }
      
      public function feedAngler() : void
      {
         var fish:Entity;
         var tween:Tween;
         var lightMC:MovieClip;
         var resetLight:* = function($lightMC:MovieClip):void
         {
            tween.to($lightMC,0.5,{
               "rotation":0,
               "ease":Back.easeInOut
            });
         };
         _fedAngler = true;
         for each(fish in _schoolFish)
         {
            if(FoodFish(fish.get(FoodFish)).state == "schooling")
            {
               if(!_filming && !super.shellApi.checkEvent("angler_captured"))
               {
                  super.playMessage("anglerOut");
               }
               if(!anglerEating())
               {
                  if(Angler(_angler.get(Angler)).lightOn)
                  {
                     tween = _angler.get(Tween);
                     lightMC = Display(_angler.get(Display)).displayObject["fish"]["light"] as MovieClip;
                     tween.to(lightMC,1,{
                        "rotation":15,
                        "ease":Bounce.easeInOut,
                        "onComplete":resetLight,
                        "onCompleteParams":[lightMC]
                     });
                     fish.remove(Swarmer);
                     swimToAngler(fish);
                     _numFishCollected--;
                     FoodFish(fish.get(FoodFish)).state = "eating";
                  }
                  Angler(_angler.get(Angler)).fishToEat = fish;
                  break;
               }
            }
         }
      }
      
      private function swimToAngler($fish:Entity) : void
      {
         var offset:Number = NaN;
         var speed:Number = NaN;
         var tween:Tween = $fish.get(Tween);
         Spatial($fish.get(Spatial)).rotation = 0;
         offset = 105;
         speed = 2.1;
         Motion($fish.get(Motion)).pause = true;
         tween.to($fish.get(Spatial),speed,{
            "x":Spatial(_angler.get(Spatial)).x + offset,
            "y":Spatial(_angler.get(Spatial)).y - 25,
            "ease":Back.easeInOut,
            "onComplete":swimToMouth,
            "onCompleteParams":[$fish],
            "onUpdate":faceAngler,
            "onUpdateParams":[$fish]
         });
      }
      
      private function faceAngler($fish:Entity) : void
      {
         var dX:Number = Spatial($fish.get(Spatial)).x - (Spatial(_angler.get(Spatial)).x + 60);
         var dY:Number = Spatial($fish.get(Spatial)).y - (Spatial(_angler.get(Spatial)).y - 65);
         var rotation:Number = Math.atan2(dY,dX) * (180 / 3.141592653589793);
         Spatial($fish.get(Spatial)).rotation = rotation;
      }
      
      private function swimToMouth($fish:Entity) : void
      {
         FoodFish($fish.get(FoodFish)).goingIntoMouth = true;
         lurchAngler($fish);
      }
      
      private function hideAngler() : void
      {
         if(!_playedHideMessage && !super.shellApi.checkEvent("angler_captured") && !_fedAngler)
         {
            super.playMessage("anglerHides");
            _playedHideMessage = true;
         }
         var tween:Tween = _angler.get(Tween);
         var fishMC:MovieClip = Display(_angler.get(Display)).displayObject["fish"] as MovieClip;
         tween.to(fishMC,2,{
            "x":-114,
            "y":7,
            "ease":Cubic.easeInOut
         });
         _filming = false;
      }
      
      private function lurchAngler($fish:Entity) : void
      {
         var fishMC:MovieClip = Display(_angler.get(Display)).displayObject["fish"] as MovieClip;
         var tween:Tween = _angler.get(Tween);
         tween.to(fishMC,0.5,{
            "x":71,
            "y":-10,
            "ease":Cubic.easeInOut,
            "onComplete":resetAngler
         });
         FSMControl(_angler.get(FSMControl)).setState("eat");
      }
      
      private function resetAngler($delay:Number = 0) : void
      {
         var fishMC:MovieClip = Display(_angler.get(Display)).displayObject["fish"] as MovieClip;
         var tween:Tween = _angler.get(Tween);
         tween.to(fishMC,2,{
            "x":-14,
            "y":7,
            "ease":Cubic.easeInOut,
            "delay":$delay
         });
      }
      
      public function getAllFish() : void
      {
         for each(var fish:Entity in _schoolFish)
         {
            pickupFish(fish);
         }
      }
      
      public function hasFish() : Boolean
      {
         for each(var fish:Entity in _schoolFish)
         {
            if(FoodFish(fish.get(FoodFish)).state == "schooling")
            {
               return true;
            }
         }
         return false;
      }
      
      public function checkFilm() : void
      {
         if(!_filmSuccessful && !super.shellApi.checkEvent("angler_captured"))
         {
            super.playMessage("filmAnglerFail");
         }
      }
      
      public function anglerEating() : Boolean
      {
         for each(var fish:Entity in _schoolFish)
         {
            if(FoodFish(fish.get(FoodFish)).state == "eating")
            {
               return true;
            }
         }
         return false;
      }
      
      public function restoreControls() : void
      {
         SceneUtil.lockInput(this,false);
         CharUtils.lockControls(this.shellApi.player,false,false);
      }
      
      private function setupBubbles() : void
      {
         BubbleGraphics.BUBBLE_1 = super._hitContainer["bubble1"];
         BubbleGraphics.BUBBLE_2 = super._hitContainer["bubble2"];
         BubbleGraphics.BUBBLE_3 = super._hitContainer["bubble3"];
         var bubbleCreator:BubblesCreator = new BubblesCreator(this,super.shellApi.player,super._hitContainer["bubblesHolder"]);
         _bubbles = bubbleCreator.CreateBubbleField(60,super._hitContainer.width,super._hitContainer.height,false,-100);
      }
   }
}

