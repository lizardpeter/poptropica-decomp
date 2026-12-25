package game.scenes.virusHunter.day2Mouth
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.systems.CameraSystem;
   import engine.systems.CameraZoomSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.day2Mouth.particles.ToothDrip;
   import game.scenes.virusHunter.day2Mouth.systems.Day2MouthTargetSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.SceneWeaponTarget;
   import game.scenes.virusHunter.shared.components.Tentacle;
   import game.scenes.virusHunter.shared.systems.TentacleSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   
   public class Day2Mouth extends ShipScene
   {
      
      private var _shipGroup:ShipGroup;
      
      private var _events:VirusHunterEvents;
      
      public function Day2Mouth()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/day2Mouth/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = this.events as VirusHunterEvents;
         setupScene();
         setupMainStreetDoor();
         setupCuts();
         setupTeethDrips();
         setupTentacles();
         setupWorms();
      }
      
      private function setupScene() : void
      {
         _shipGroup = this.getGroupById("shipGroup") as ShipGroup;
         _shipGroup.createSceneWeaponTargets(this._hitContainer);
         _shipGroup.createOffscreenSpawn("redBloodCell",6,0.5,40,140,5);
         this.addSystem(new Day2MouthTargetSystem(_shipGroup.enemyCreator,this._events),14);
         var zoom:CameraZoomSystem = this.getSystem(CameraZoomSystem) as CameraZoomSystem;
         zoom.scaleTarget = 0.5;
         zoom.scaleRate = 1;
      }
      
      private function setupMainStreetDoor() : void
      {
         if(!this.shellApi.checkEvent("worm_boss_defeated"))
         {
            this.getEntityById("doorMainStreet").add(new Sleep(true,true));
         }
      }
      
      private function setupCuts() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var cut:Entity = null;
         var y:int = 0;
         this.addSystem(new BitmapSequenceSystem(),6);
         for(i = 1; i <= 5; )
         {
            clip = this._hitContainer["cut" + i + "Art"]["animation"];
            cut = BitmapTimelineCreator.createBitmapTimeline(clip);
            this.addEntity(cut);
            cut.add(new Id("cut" + i + "Art"));
            cut.add(new Audio());
            if(this.shellApi.checkEvent("dog_cut_cured_" + i))
            {
               cut.get(Timeline).gotoAndStop("end");
               this.removeEntity(this.getEntityById("cut" + i));
            }
            else
            {
               if(i == 2 || i == 3)
               {
                  y = 100;
               }
               else
               {
                  y = -100;
               }
               _shipGroup.addSpawn(this.getEntityById("cut" + i + "Target"),"redBloodCell",15,new Point(40,40),new Point(-30,y),new Point(30,y),0.5);
            }
            i++;
         }
      }
      
      private function setupTeethDrips() : void
      {
         var drip:ToothDrip = new ToothDrip();
         drip.init(new Point(220,270),new Point(2355,560));
         var emitter:Entity = EmitterCreator.create(this,this._hitContainer,drip,0,0,null,"toothDrip",null);
         SceneUtil.addTimedEvent(this,new TimedEvent(0,0,Command.create(handleDrip,emitter)));
      }
      
      private function handleDrip(emitter:Entity) : void
      {
         if(Math.random() < 0.02)
         {
            Emitter(emitter.get(Emitter)).emitter.start();
         }
      }
      
      private function setupTentacles() : void
      {
         var i:uint = 0;
         var tentacle:Entity = null;
         var sprite:Sprite = null;
         var spatial:Spatial = null;
         var audio:Audio = null;
         var tent:Tentacle = null;
         var target:DamageTarget = null;
         var hazard:Hazard = null;
         var hasTentacles:Boolean = false;
         for(i = 1; i <= 2; )
         {
            if(!this.shellApi.checkEvent("worm_cleared_" + i))
            {
               hasTentacles = true;
               tentacle = new Entity();
               this.addEntity(tentacle);
               sprite = new Sprite();
               sprite.mouseChildren = false;
               sprite.mouseEnabled = false;
               tentacle.add(new Display(sprite,this._hitContainer));
               switch(int(i) - 1)
               {
                  case 0:
                     spatial = new Spatial(4460,330);
                     spatial.rotation = 75;
                     break;
                  case 1:
                     spatial = new Spatial(2960,1970);
                     spatial.rotation = -45;
               }
               tentacle.add(spatial);
               tentacle.add(new Id("tentacle" + i + "Target"));
               tentacle.add(new Sleep(false,true));
               tentacle.add(new MovieClipHit("enemyHit","ship"));
               tentacle.add(new SceneWeaponTarget());
               audio = new Audio();
               tentacle.add(audio);
               audio.play("effects/tendrils_idle_01_L.mp3",true,["effects","position"]);
               tentacle.add(new AudioRange(3000));
               tent = new Tentacle(30);
               tent.target = this.shellApi.player.get(Spatial);
               tent.minDistance = 800;
               tent.maxDistance = 1400;
               tent.maxMagnitude = 0.12;
               tentacle.add(tent);
               target = new DamageTarget();
               target.maxDamage = 10;
               target.damageFactor = new Dictionary();
               target.damageFactor["basicGun"] = 1;
               target.damageFactor["scalpel"] = 1;
               target.hitParticleColor1 = 3158805;
               target.hitParticleColor2 = 10924104;
               tentacle.add(target);
               hazard = new Hazard();
               hazard.damage = 0.2;
               hazard.coolDown = 0.75;
               tentacle.add(hazard);
            }
            i++;
         }
         if(hasTentacles)
         {
            this.addSystem(new TentacleSystem(),114);
         }
      }
      
      private function setupWorms() : void
      {
         var i:uint = 0;
         var sprite:Sprite = null;
         var entity:Entity = null;
         var sleep:Sleep = null;
         var tween:Tween = null;
         var eatingSound:Entity = null;
         var audio:Audio = null;
         var hasWorms:Boolean = false;
         if(this.shellApi.checkEvent("retract_worms"))
         {
            this.shellApi.removeEvent("retract_worms");
            this.handleWormCameraPan();
         }
         for(i = 1; i <= 9; )
         {
            sprite = super.convertToBitmapSprite(this._hitContainer["worm" + i + "Art"]).sprite;
            DisplayUtils.moveToTop(sprite);
            entity = EntityUtils.createSpatialEntity(this,sprite);
            sleep = new Sleep();
            entity.add(sleep);
            entity.add(new Id("worm" + i));
            tween = new Tween();
            entity.add(tween);
            if(this.shellApi.checkEvent("worm_cleared_" + i))
            {
               this.removeEntity(this.getEntityById("worm" + i + "Color"));
               sleep.sleeping = false;
               sleep.ignoreOffscreenSleep = true;
               if(!this.shellApi.checkEvent("worm_retracted_" + i))
               {
                  this.shellApi.completeEvent("worm_retracted_" + i);
                  switch(int(i) - 1)
                  {
                     case 0:
                     case 1:
                        this.removeEntity(entity);
                        break;
                     case 2:
                     case 5:
                        this.retractWorm(entity,true);
                        break;
                     case 3:
                     case 4:
                     case 6:
                     case 7:
                     case 8:
                        this.retractWorm(entity,false);
                  }
               }
               else
               {
                  this.removeEntity(entity);
               }
            }
            else
            {
               hasWorms = true;
               this.scaleIn(entity.get(Spatial),tween);
            }
            i++;
         }
         if(hasWorms)
         {
            this.getEntityById("doorLungs").add(new Sleep(true,true));
            eatingSound = new Entity();
            this.addEntity(eatingSound);
            audio = new Audio();
            eatingSound.add(audio);
            audio.play("effects/worms_eating_01_L.mp3",true,["effects","position"]);
            eatingSound.add(new AudioRange(1300));
            eatingSound.add(new Spatial(4300,1870));
         }
      }
      
      private function handleWormCameraPan() : void
      {
         SceneUtil.lockInput(this);
         var camera:CameraSystem = this.getSystem(CameraSystem) as CameraSystem;
         camera.target = new Spatial(4260,1800);
         SceneUtil.addTimedEvent(this,new TimedEvent(5,-1,Command.create(handleCameraPlayer,camera)));
      }
      
      private function handleCameraPlayer(camera:CameraSystem) : void
      {
         SceneUtil.lockInput(this,false);
         camera.target = this.shellApi.player.get(Spatial);
      }
      
      private function retractWorm(worm:Entity, retractRight:Boolean) : void
      {
         var rotation:Number = NaN;
         var object:Object = null;
         var x:Number = NaN;
         var y:Number = NaN;
         var tween:Tween = worm.get(Tween);
         var spatial:Spatial = worm.get(Spatial);
         if(retractRight)
         {
            rotation = spatial.rotation + 20;
            x = spatial.x + 1000;
            object = {
               "rotation":rotation,
               "x":x,
               "ease":Quad.easeInOut,
               "onComplete":handleWormMoved,
               "onCompleteParams":[worm]
            };
            tween.to(spatial,5,object);
         }
         else
         {
            rotation = spatial.rotation - 40;
            x = spatial.x - 1000;
            y = spatial.y + 1000;
            object = {
               "rotation":rotation,
               "x":x,
               "y":y,
               "ease":Quad.easeInOut,
               "onComplete":handleWormMoved,
               "onCompleteParams":[worm]
            };
            tween.to(spatial,5,object);
         }
      }
      
      private function handleWormMoved(worm:Entity) : void
      {
         this.removeEntity(worm);
      }
      
      private function scaleIn(spatial:Spatial, tween:Tween) : void
      {
         tween.to(spatial,Utils.randNumInRange(1,2),{
            "scaleX":1,
            "ease":Quad.easeInOut,
            "onComplete":scaleOut,
            "onCompleteParams":[spatial,tween]
         });
      }
      
      private function scaleOut(spatial:Spatial, tween:Tween) : void
      {
         tween.to(spatial,Utils.randNumInRange(1,2),{
            "scaleX":1.1,
            "ease":Quad.easeInOut,
            "onComplete":scaleIn,
            "onCompleteParams":[spatial,tween]
         });
      }
   }
}

