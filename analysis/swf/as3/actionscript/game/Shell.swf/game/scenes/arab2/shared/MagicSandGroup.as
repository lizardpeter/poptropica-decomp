package game.scenes.arab2.shared
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.Emitter;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.hit.Platform;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.LabelHandler;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.GameScene;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.arab1.shared.particles.EmberParticles;
   import game.scenes.arab1.shared.particles.SmokeParticles;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class MagicSandGroup extends Group
   {
      
      public static const GROUP_ID:String = "MagicSandGroup";
      
      private var _container:DisplayObjectContainer;
      
      private var _bombEffect:Entity;
      
      private var _smokeParticleEmitter:Entity;
      
      private var _smokeParticles:SmokeParticles;
      
      private var _emberParticles:EmberParticles;
      
      private var _emberParticleEmitter:Entity;
      
      private var _sparkParticles:SparkleBlast;
      
      private var _sparkParticleEmitter:Entity;
      
      private var _smokeClip:DisplayObjectContainer;
      
      public var effectDuration:Number = 5;
      
      public var resetTimerEnabled:Boolean = true;
      
      public var platEffected:Signal = new Signal(String);
      
      private const POP_SOUND:String = "effects/small_explosion_03.mp3";
      
      private const FADE_SOUND:String = "effects/sand_slide_01.mp3";
      
      private const EXPLOSION_PATH:String = "scenes/arab2/shared/sb_explosion.swf";
      
      private const SMOKE_PATH:String = "scenes/arab2/shared/smoke_particle_genie.swf";
      
      public function MagicSandGroup(container:DisplayObjectContainer)
      {
         super();
         this.id = "MagicSandGroup";
         _container = container;
      }
      
      override public function added() : void
      {
         this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/arab2/shared/sb_explosion.swf",createBombEffect);
      }
      
      public function setupPlatforms() : void
      {
         var sandPlatform:Entity = null;
         var sandArt:Entity = null;
         var sharedSequence:BitmapSequence = null;
         var i:int = 0;
         for(i = 0; null != _container["magicSandArt" + i]; )
         {
            DisplayUtils.moveToTop(_container["magicSandArt" + i]);
            sandArt = EntityUtils.createMovingTimelineEntity(parent,_container["magicSandArt" + i],_container,false,22);
            if(PerformanceUtils.qualityLevel < 60)
            {
               if(!sharedSequence)
               {
                  sharedSequence = BitmapTimelineCreator.createSequence(_container["magicSandArt" + i],true,PerformanceUtils.defaultBitmapQuality);
               }
               sandArt = BitmapTimelineCreator.convertToBitmapTimeline(sandArt,null,true,sharedSequence,PerformanceUtils.defaultBitmapQuality,22);
            }
            sandArt.add(new Id("magicSandArt" + i));
            sandPlatform = parent.getEntityById("magicSandPlat" + i);
            sandPlatform.get(Display).visible = false;
            sandPlatform.add(new MagicSand());
            sandPlatform.add(new Sleep(false,true));
            sandArt.add(new Sleep(false,true));
            i++;
         }
      }
      
      public function explodeAt(spatial:Spatial) : void
      {
         var effectSpatial:Spatial = _bombEffect.get(Spatial);
         effectSpatial.x = spatial.x;
         effectSpatial.y = spatial.y;
         var timelineEntity:Entity = Children(_bombEffect.get(Children)).children[0];
         Timeline(timelineEntity.get(Timeline)).gotoAndPlay(2);
         addMagicSparks(effectSpatial);
         _smokeParticles.puff();
         if(PerformanceUtils.qualityLevel >= 60)
         {
            _emberParticles.puff();
         }
         AudioUtils.play(parent,"effects/small_explosion_03.mp3",2,false,null,null,0.5);
      }
      
      private function addMagicSparks(spatial:Spatial) : void
      {
         _sparkParticles = new SparkleBlast();
         if(PerformanceUtils.qualityLevel < 60)
         {
            _sparkParticles.init(this,Command.create(cleanUp,_sparkParticleEmitter),spatial.x,spatial.y,90,50);
         }
         else
         {
            _sparkParticles.init(this,Command.create(cleanUp,_sparkParticleEmitter),spatial.x,spatial.y,90,100);
         }
         _sparkParticleEmitter = EmitterCreator.create(parent,_container,_sparkParticles,0,0,_bombEffect,null);
      }
      
      private function cleanUp(ent:Entity) : void
      {
         if(ent != null)
         {
            removeEntity(ent);
         }
      }
      
      private function createBombEffect(clip:MovieClip) : void
      {
         if(PlatformUtils.isMobileOS)
         {
            PlatformerGameScene(parent).convertContainer(clip);
         }
         _bombEffect = EntityUtils.createSpatialEntity(parent,clip,_container);
         TimelineUtils.convertClip(clip as MovieClip,parent,null,_bombEffect,true,25);
         _bombEffect.add(new Id("bombEffect"));
         parent.shellApi.loadFile(parent.shellApi.assetPrefix + "scenes/arab2/shared/smoke_particle_genie.swf",setupSmokeParticles);
      }
      
      private function setupSmokeParticles(clip:DisplayObjectContainer) : void
      {
         if(PlatformUtils.isMobileOS)
         {
            PlatformerGameScene(parent).convertContainer(clip);
         }
         _smokeClip = clip;
         _smokeParticles = new SmokeParticles();
         _smokeParticleEmitter = EmitterCreator.create(parent,_container,_smokeParticles,0,-20,null,null,_bombEffect.get(Spatial));
         _smokeParticles.init(parent,clip,2,70);
         if(PerformanceUtils.qualityLevel >= 60)
         {
            _emberParticles = new EmberParticles();
            _emberParticleEmitter = EmitterCreator.create(parent,_container,_emberParticles,0,0,null,null,_bombEffect.get(Spatial));
            _emberParticles.init(parent);
         }
         DisplayUtils.moveToTop(Display(_bombEffect.get(Display)).displayObject);
      }
      
      public function applyMagicSandEffect(platform:Entity, duration:Number = 0) : void
      {
         if(duration > 0)
         {
            effectDuration = duration;
         }
         var i:String = platform.get(Id).id;
         i = i.substr(i.length - 1);
         var art:Entity = parent.getEntityById("magicSandArt" + i);
         platEffected.dispatch(i);
         var timeline:Timeline = art.get(Timeline);
         timeline.gotoAndPlay("start");
         if(!timeline.labelHandlers)
         {
            timeline.labelHandlers = new Vector.<LabelHandler>();
         }
         timeline.handleLabel("loop",Command.create(killPlatform,platform));
         startParticles(art);
         if(resetTimerEnabled)
         {
            SceneUtil.addTimedEvent(platform.group,new TimedEvent(effectDuration,1,Command.create(removeMagicSandEffect,platform,art)));
         }
         AudioUtils.playSoundFromEntity(platform,"effects/sand_slide_01.mp3",500,0.3,1.2,Quad.easeInOut);
      }
      
      public function resetSand(sandPlatform:Entity, sandArt:Entity) : void
      {
         removeMagicSandEffect(sandPlatform,sandArt);
      }
      
      private function killPlatform(platform:Entity) : void
      {
         platform.remove(Platform);
      }
      
      private function removeMagicSandEffect(platform:Entity, art:Entity) : void
      {
         stopParticles(art);
         var timeline:Timeline = art.get(Timeline);
         timeline.gotoAndPlay("fade");
         timeline.handleLabel("end",Command.create(addPlatform,platform));
         AudioUtils.playSoundFromEntity(platform,"effects/sand_slide_01.mp3",500,0.1,0.8,Quad.easeInOut);
      }
      
      private function addPlatform(platform:Entity) : void
      {
         platform.add(new Platform());
      }
      
      private function blowUp(node:SpecialAbilityNode, bomb:Entity) : void
      {
         explodeAt(bomb.get(Spatial));
         node.owning.group.removeEntity(bomb);
      }
      
      private function stopParticles(artEnt:Entity) : void
      {
         var sparkleEnt:Entity = null;
         if(artEnt.has(Children))
         {
            sparkleEnt = Children(artEnt.get(Children)).getChildByName("emitter");
            Emitter(sparkleEnt.get(Emitter)).stop = true;
         }
      }
      
      private function startParticles(artEnt:Entity) : void
      {
         var sparkleEnt:Entity = null;
         var box:RectangleZone = null;
         var sparkles:Emitter2D = null;
         var pos:Spatial = artEnt.get(Spatial);
         if(artEnt.has(Children))
         {
            sparkleEnt = Children(artEnt.get(Children)).getChildByName("emitter");
         }
         if(sparkleEnt == null)
         {
            box = new RectangleZone(pos.x - pos.width / 2,pos.y - pos.height / 2,pos.x + pos.width / 2,pos.y + pos.height / 2);
            sparkles = new Emitter2D();
            sparkles.counter = new Random(10,25);
            sparkles.addInitializer(new ImageClass(Dot,[1.8,15184191],true));
            sparkles.addInitializer(new Position(box));
            sparkles.addInitializer(new Lifetime(1.8));
            sparkles.addInitializer(new AlphaInit(0.7,1));
            sparkles.addAction(new Move());
            sparkles.addAction(new Accelerate(0,35));
            sparkles.addAction(new RandomDrift(60,10));
            sparkles.addAction(new Fade(1,0));
            sparkles.addAction(new Age());
            sparkleEnt = EmitterCreator.create(artEnt.group,GameScene(artEnt.group).hitContainer,sparkles,0,0,artEnt);
         }
         else
         {
            Emitter(sparkleEnt.get(Emitter)).start = true;
         }
      }
   }
}

