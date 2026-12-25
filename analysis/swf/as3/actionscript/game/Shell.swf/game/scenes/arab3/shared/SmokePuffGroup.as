package game.scenes.arab3.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Dialog;
   import game.components.entity.Parent;
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.character.part.eye.Eyes;
   import game.components.motion.FollowTarget;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.Attack;
   import game.data.animation.entity.character.Genie;
   import game.data.animation.entity.character.KeyboardTyping;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Sword;
   import game.data.character.part.eye.EyeBallData;
   import game.managers.EntityPool;
   import game.scenes.arab1.shared.particles.SmokeParticles;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SkinUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.counters.ZeroCounter;
   import org.flintparticles.common.easing.Back;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.GravityWell;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class SmokePuffGroup extends Group
   {
      
      public var smokeLoadCompleted:Signal = new Signal();
      
      private const ENDING:String = "ending";
      
      private const TRIGGER:String = "trigger";
      
      private const SPELL_SMOKE:String = "spell_smoke";
      
      private const THIEF_SPELL_SMOKE:String = "thief_spell_smoke";
      
      private const JINN_TAIL_SMOKE:String = "jinn_tail_smoke";
      
      private const THIEF_TAIL_SMOKE:String = "thief_tail_smoke";
      
      private const SMOKE_PATH:String = "scenes/arab2/shared/smoke_particle_genie.swf";
      
      private const THIEF_SMOKE_PATH:String = "scenes/arab2/shared/smoke_particle_altar.swf";
      
      private const LAMP:String = "an3_lamp1";
      
      private const MAGIC_HANDS:String = "an3_magichands";
      
      private const MAGIC_HANDS2:String = "an3_magichands-red";
      
      private var _hasGenie:Boolean;
      
      private var _hasThiefGenie:Boolean;
      
      private var _numberSpellTargets:Number;
      
      private var _numberThiefSpellTargets:Number;
      
      private var _container:DisplayObjectContainer;
      
      private var _smokePool:EntityPool;
      
      private var _lampSmokes:Vector.<Entity>;
      
      private var _linkedToLamp:Boolean = false;
      
      private var _gravityWell:GravityWell;
      
      public var _tailSmoke:Entity;
      
      private var _jinn:Entity;
      
      private var _lifetimeTail:Lifetime;
      
      private var _velocityTail:Velocity;
      
      private var _deathZoneTail:DeathZone;
      
      private var _fadeTail:Fade;
      
      private var _scaleTail:ScaleImage;
      
      public function SmokePuffGroup()
      {
         super();
      }
      
      public function initJinnSmoke(group:Group, container:DisplayObjectContainer, numberSpellTargets:int = 1, numberThiefSpellTargets:Number = 0) : void
      {
         this.parent = group;
         _container = container;
         _smokePool = new EntityPool();
         _smokePool.setSize("spell_smoke",numberSpellTargets);
         _hasGenie = numberSpellTargets > 0;
         _hasThiefGenie = numberThiefSpellTargets > 0;
         _numberSpellTargets = numberSpellTargets;
         _numberThiefSpellTargets = numberThiefSpellTargets;
         if(_hasGenie)
         {
            _smokePool.setSize("jinn_tail_smoke",1);
            _gravityWell = new GravityWell();
         }
         if(_numberSpellTargets > 0)
         {
            parent.shellApi.loadFile(parent.shellApi.assetPrefix + "scenes/arab2/shared/smoke_particle_genie.swf",createSpellSmoke);
         }
         else if(_numberThiefSpellTargets)
         {
            parent.shellApi.loadFile(parent.shellApi.assetPrefix + "scenes/arab2/shared/smoke_particle_altar.swf",Command.create(createSpellSmoke,true));
         }
         else
         {
            smokeLoadCompleted.dispatch();
         }
      }
      
      private function createSpellSmoke(clip:DisplayObjectContainer, isThief:Boolean = false) : void
      {
         var emitter2D:* = null;
         var number:int = 0;
         var particles:SmokeParticles = null;
         var smoke:Entity = null;
         var color:int = 0;
         var limit:Number = isThief ? _numberThiefSpellTargets : _numberSpellTargets;
         var type:String = isThief ? "thief_spell_smoke" : "spell_smoke";
         for(number = 0; number < limit; )
         {
            particles = new SmokeParticles();
            smoke = EmitterCreator.create(parent,_container,particles,0,0,null,null,null,true);
            particles.init(parent,clip,2,45,80,1,-200,40,false,color,false);
            _smokePool.release(smoke,type);
            number++;
         }
         if(!isThief && _numberThiefSpellTargets > 0)
         {
            parent.shellApi.loadFile(parent.shellApi.assetPrefix + "scenes/arab2/shared/smoke_particle_altar.swf",Command.create(createSpellSmoke,true));
         }
         if(!_hasGenie && !_hasThiefGenie)
         {
            smokeLoadCompleted.dispatch();
         }
         else if(_hasGenie)
         {
            parent.shellApi.loadFile(parent.shellApi.assetPrefix + "scenes/arab2/shared/smoke_particle_genie.swf",createJinnSmoke);
         }
         else
         {
            parent.shellApi.loadFile(parent.shellApi.assetPrefix + "scenes/arab2/shared/smoke_particle_altar.swf",Command.create(createJinnSmoke,true));
         }
      }
      
      private function createJinnSmoke(clip:DisplayObjectContainer, isThief:Boolean = false) : void
      {
         setIdleValues();
         if(!isThief)
         {
            makeJinnSmoke(clip,"jinn_tail_smoke");
         }
         else
         {
            makeJinnSmoke(clip,"thief_tail_smoke");
         }
      }
      
      private function makeJinnSmoke(clip:DisplayObjectContainer, type:String) : void
      {
         var emitter2D:Emitter2D = null;
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(clip);
         emitter2D = new Emitter2D();
         emitter2D.addInitializer(new BitmapImage(bitmapData,true,20));
         emitter2D.addInitializer(new Position(new EllipseZone(new Point(-bitmapData.width / 3,-bitmapData.height / 3),4,4)));
         emitter2D.addInitializer(_lifetimeTail);
         emitter2D.addInitializer(_velocityTail);
         emitter2D.addAction(new Age(Back.easeInOut));
         emitter2D.addAction(new Move());
         emitter2D.addAction(_fadeTail);
         emitter2D.addAction(_scaleTail);
         var smoke:Entity = EmitterCreator.create(parent,_container,emitter2D,0,0,null,"jinn_tail_smoke",null,true);
         _smokePool.release(smoke,type);
         if(type == "jinn_tail_smoke" && _hasThiefGenie)
         {
            parent.shellApi.loadFile(parent.shellApi.assetPrefix + "scenes/arab2/shared/smoke_particle_altar.swf",Command.create(createJinnSmoke,true));
         }
         else
         {
            smokeLoadCompleted.dispatch();
         }
      }
      
      private function setIdleValues() : void
      {
         _fadeTail = new Fade(0.8,0.2);
         _lifetimeTail = new Lifetime(1.2,1.5);
         _scaleTail = new ScaleImage(0.4,0);
         _velocityTail = new Velocity(new LineZone(new Point(0,20),new Point(0,60)));
      }
      
      public function addJinnTailSmoke(jinn:Entity, isThief:Boolean = false) : void
      {
         var emitter2D:Emitter2D = null;
         var followTarget:FollowTarget = null;
         var tail:Entity = null;
         var type:String = isThief ? "thief_tail_smoke" : "jinn_tail_smoke";
         _tailSmoke = _smokePool.request(type);
         if(_tailSmoke)
         {
            followTarget = new FollowTarget(jinn.get(Spatial));
            tail = SkinUtils.getSkinPartEntity(jinn,"pants");
            if(PlatformUtils.isDesktop)
            {
               Display(tail.get(Display)).displayObject["tail"].visible = false;
               followTarget.offset = new Point(-10,14);
               followTarget.allowXFlip = true;
               emitter2D = _tailSmoke.get(Emitter).emitter;
               emitter2D.counter = new Random(1,4);
            }
            else
            {
               followTarget.offset = new Point(-30,30);
               followTarget.allowXFlip = true;
               emitter2D = _tailSmoke.get(Emitter).emitter;
               emitter2D.counter = new ZeroCounter();
               _smokePool.release(_tailSmoke,type);
            }
            DisplayUtils.moveToOverUnder(Display(_tailSmoke.get(Display)).displayObject,Display(jinn.get(Display)).displayObject,false);
            EntityUtils.addParentChild(_tailSmoke,jinn);
            _tailSmoke.add(followTarget);
         }
      }
      
      public function startSpellCasting(caster:Entity, isThief:Boolean = false) : void
      {
         AudioUtils.play(this,"effects/magic_chimes.mp3",1,true,["fade"]);
         CharUtils.setAnim(caster,KeyboardTyping);
         var magicSparkle:String = isThief ? "an3_magichands-red" : "an3_magichands";
         SkinUtils.setSkinPart(caster,"item",magicSparkle,true);
         SkinUtils.setSkinPart(caster,"item2",magicSparkle,true);
         var timeline:Timeline = caster.get(Timeline);
         if(!timeline.labelHandlers.length > 0)
         {
            _jinn = caster;
            timeline.handleLabel("saluteend",loopCast,false);
         }
      }
      
      private function loopCast() : void
      {
         Timeline(_jinn.get(Timeline)).gotoAndPlay("idle");
      }
      
      public function stopSpellCasting(caster:Entity) : void
      {
         AudioUtils.stop(this,"effects/magic_chimes.mp3");
         CharUtils.setAnim(caster,Stand);
         SkinUtils.emptySkinPart(caster,"item");
         SkinUtils.emptySkinPart(caster,"item2");
         var timeline:Timeline = caster.get(Timeline);
         timeline.removeLabelHandler(loopCast);
      }
      
      public function castSpell(caster:Entity, targets:Vector.<Entity>, castFunction:Function = null, endFunction:Function = null, longSmoke:Boolean = false, continueToCast:Boolean = false, isThief:Boolean = false) : void
      {
         var timeline:Timeline = caster.get(Timeline);
         var type:String = isThief ? "thief_spell_smoke" : "spell_smoke";
         CharUtils.setAnim(caster,Attack,false,0,0,true);
         timeline.handleLabel("trigger",Command.create(grantWish,caster,targets,castFunction,endFunction,longSmoke,continueToCast,type));
         if(!continueToCast)
         {
            timeline.removeLabelHandler(loopCast);
            timeline.handleLabel("ending",Command.create(setStand,caster));
         }
      }
      
      private function grantWish(caster:Entity, targets:Vector.<Entity>, castFunction:Function, endFunction:Function, longSmoke:Boolean = false, continueToCast:Boolean = false, type:String = null) : void
      {
         var target:Entity = null;
         var jinnSmoke:Entity = null;
         var spatial:Spatial = null;
         var smokeSpatial:Spatial = null;
         var smokeParticles:SmokeParticles = null;
         for each(target in targets)
         {
            AudioUtils.play(this,"effects/poof_02.mp3");
            jinnSmoke = _smokePool.request(type);
            if(jinnSmoke)
            {
               if(target && target.has(Spatial))
               {
                  spatial = target.get(Spatial);
                  smokeSpatial = jinnSmoke.get(Spatial);
                  smokeSpatial.x = spatial.x;
                  smokeSpatial.y = spatial.y;
               }
               jinnSmoke.add(new FollowTarget(spatial));
               smokeParticles = Emitter(jinnSmoke.get(Emitter)).emitter as SmokeParticles;
               if(longSmoke)
               {
                  smokeParticles.screen();
               }
               else
               {
                  smokeParticles.puff();
               }
               DisplayUtils.moveToTop(Display(jinnSmoke.get(Display)).displayObject);
               if(Boolean(endFunction))
               {
                  smokeParticles.endParticle.addOnce(Command.create(handleSmoke,jinnSmoke,type));
               }
            }
         }
         if(Boolean(castFunction))
         {
            castFunction();
         }
         if(Boolean(endFunction))
         {
            smokeParticles.endParticle.addOnce(endFunction);
         }
         if(!continueToCast)
         {
            SkinUtils.emptySkinPart(caster,"item");
            SkinUtils.emptySkinPart(caster,"item2");
            CharUtils.setAnim(caster,Genie);
            AudioUtils.stop(this,"effects/magic_chimes.mp3");
         }
      }
      
      public function handleSmoke(jinnSmoke:Entity, type:String) : void
      {
         _smokePool.release(jinnSmoke,type);
      }
      
      private function setStand(caster:Entity) : void
      {
         CharUtils.setAnim(caster,Stand,false,0,0,true);
      }
      
      public function poofAt(target:Entity, duration:Number = 1, stream:Boolean = true, handler:Function = null, isThief:Boolean = false) : Entity
      {
         var spatial:Spatial = null;
         var smokeSpatial:Spatial = null;
         var smokeParticles:SmokeParticles = null;
         AudioUtils.play(this,"effects/poof_02.mp3");
         var type:String = isThief ? "thief_spell_smoke" : "spell_smoke";
         var jinnSmoke:Entity = _smokePool.request(type);
         if(jinnSmoke)
         {
            if(target && target.has(Spatial))
            {
               spatial = target.get(Spatial);
               smokeSpatial = jinnSmoke.get(Spatial);
               smokeSpatial.x = spatial.x;
               smokeSpatial.y = spatial.y;
            }
            jinnSmoke.add(new FollowTarget(spatial));
            smokeParticles = Emitter(jinnSmoke.get(Emitter)).emitter as SmokeParticles;
            if(stream)
            {
               smokeParticles.stream(duration,25);
            }
            else
            {
               smokeParticles.screen();
            }
            smokeParticles.endParticle.addOnce(Command.create(endParticles,jinnSmoke,type,handler));
         }
         return jinnSmoke;
      }
      
      private function endParticles(jinnSmoke:Entity, type:String, handler:Function = null) : void
      {
         _smokePool.release(jinnSmoke,type);
         if(Boolean(handler))
         {
            handler();
         }
      }
      
      public function trapJinn(jinn:Entity, lampHolder:Entity, trapHandler:Function = null, lamp:Entity = null, dialogId:String = null) : void
      {
         var holderSpatial:Spatial = null;
         var faceRight:Boolean = false;
         var jinnSpatial:Spatial = jinn.get(Spatial);
         if(lampHolder)
         {
            holderSpatial = lampHolder.get(Spatial);
            faceRight = jinnSpatial.x < holderSpatial.x ? false : true;
            CharUtils.setDirection(lampHolder,faceRight);
            CharUtils.setDirection(jinn,!faceRight);
            if(!lamp)
            {
               SkinUtils.setSkinPart(lampHolder,"item","an3_lamp1",true,Command.create(readyToTrapJinn,jinn,lampHolder,trapHandler,dialogId));
            }
            else
            {
               readyToTrapJinn(null,jinn,lampHolder,trapHandler,dialogId);
            }
         }
         else
         {
            linkJinnToLamp(jinn,null,lamp,trapHandler);
         }
      }
      
      private function readyToTrapJinn(skinPart:SkinPart, jinn:Entity, lampHolder:Entity, trapHandler:Function = null, dialogId:String = null) : void
      {
         var dialog:Dialog = null;
         CharUtils.setAnim(lampHolder,Sword,false,0,0,true);
         var timeline:Timeline = lampHolder.get(Timeline);
         timeline.handleLabel("fire",Command.create(linkJinnToLamp,jinn,lampHolder));
         if(dialogId)
         {
            dialog = lampHolder.get(Dialog);
            dialog.sayById(dialogId);
            if(Boolean(trapHandler))
            {
               dialog.complete.addOnce(trapHandler);
            }
         }
      }
      
      private function linkJinnToLamp(jinn:Entity, lampHolder:Entity, lamp:Entity = null, trapHandler:Function = null) : void
      {
         var timeline:Timeline = null;
         var eyeballDatum:EyeBallData = null;
         _linkedToLamp = true;
         if(lampHolder && !lamp)
         {
            timeline = lampHolder.get(Timeline);
            timeline.stop();
            lamp = SkinUtils.getSkinPartEntity(lampHolder,"item");
         }
         else
         {
            trapHandler();
         }
         var eyeEntity:Entity = SkinUtils.getSkinPartEntity(jinn,"eyes");
         var eyeballData:Vector.<EyeBallData> = new <EyeBallData>[eyeEntity.get(Eyes).eye1,eyeEntity.get(Eyes).eye2];
         for each(eyeballDatum in eyeballData)
         {
            if(Id(jinn.get(Id)).id == "genieThief")
            {
               eyeballDatum.pupil.transform.colorTransform = new ColorTransform(1,1,1,1,175,0,80);
            }
            else
            {
               eyeballDatum.pupil.transform.colorTransform = new ColorTransform(1,1,1,1,0,92,204);
            }
         }
         linkSmokeToLamp(jinn,lamp);
         SkinUtils.setEyeStates(jinn,"squint","front");
         SkinUtils.setSkinPart(jinn,"mouth","greekwarrior");
         CharUtils.setAnim(jinn,Genie,false,0,0,true);
         timeline = jinn.get(Timeline);
         timeline.handleLabel("saluteend",Command.create(jinnIdleHandler,jinn),false);
      }
      
      private function jinnIdleHandler(jinn:Entity) : void
      {
         var timeline:Timeline = jinn.get(Timeline);
         if(_linkedToLamp)
         {
            timeline.gotoAndPlay("idle");
         }
         else
         {
            timeline.removeLabelHandler(jinnIdleHandler);
         }
      }
      
      private function linkSmokeToLamp(jinn:Entity, lamp:Entity, isThief:Boolean = false) : void
      {
         var type:String = null;
         var emitter2D:Emitter2D = null;
         var spatial:Spatial = null;
         var x:Number = NaN;
         var x2:Number = NaN;
         var y:Number = NaN;
         var y2:Number = NaN;
         var lampLip:MovieClip = Display(lamp.get(Display)).displayObject["lip"];
         var lampPoint:Point = DisplayUtils.localToLocal(lampLip,_container);
         var rate:Number = 20;
         if(!PlatformUtils.isDesktop)
         {
            type = isThief ? "thief_tail_smoke" : "jinn_tail_smoke";
            _tailSmoke = _smokePool.request(type);
            rate = 10;
         }
         if(_tailSmoke)
         {
            emitter2D = _tailSmoke.get(Emitter).emitter;
            spatial = _tailSmoke.get(Spatial);
            x = Math.abs(lampPoint.x - spatial.x);
            x2 = x * x;
            y = Math.abs(lampPoint.y - spatial.y);
            y2 = y * y;
            _gravityWell.power = (x2 + y2) / 50;
            _gravityWell.x = lampPoint.x;
            _gravityWell.y = lampPoint.y;
            emitter2D.addAction(_gravityWell);
            emitter2D.counter = new Steady(rate);
            emitter2D.removeInitializer(_lifetimeTail);
            emitter2D.removeInitializer(_velocityTail);
            emitter2D.removeAction(_fadeTail);
            emitter2D.removeAction(_scaleTail);
            _lifetimeTail = new Lifetime(1.2,1.5);
            _velocityTail = new Velocity(new LineZone(new Point(0,0),new Point((lampPoint.x - spatial.x) / 2,(lampPoint.y - spatial.y) / 2)));
            _deathZoneTail = new DeathZone(new RectangleZone(spatial.x - lampPoint.x,spatial.y - 100,spatial.x,lampPoint.y),true);
            _fadeTail = new Fade(0.5,0.4);
            if(PlatformUtils.isDesktop)
            {
               _scaleTail = new ScaleImage(0.4,0.2);
            }
            else
            {
               _scaleTail = new ScaleImage(0.2,0.1);
            }
            emitter2D.addInitializer(_lifetimeTail);
            emitter2D.addInitializer(_velocityTail);
            emitter2D.addAction(_deathZoneTail);
            emitter2D.addAction(_fadeTail);
            emitter2D.addAction(_scaleTail);
         }
      }
      
      public function releaseJinn(jinn:Entity, isThief:Boolean = false) : void
      {
         var eyeballDatum:EyeBallData = null;
         var type:String = null;
         var eyeEntity:Entity = SkinUtils.getSkinPartEntity(jinn,"eyes");
         var eyeballData:Vector.<EyeBallData> = new <EyeBallData>[eyeEntity.get(Eyes).eye1,eyeEntity.get(Eyes).eye2];
         for each(eyeballDatum in eyeballData)
         {
            eyeballDatum.pupil.transform.colorTransform = new ColorTransform(1,1,1,1,0,0,0);
         }
         if(_tailSmoke)
         {
            type = isThief ? "thief_tail_smoke" : "jinn_tail_smoke";
            _tailSmoke.remove(Parent);
            _smokePool.release(_tailSmoke,type);
            _tailSmoke = null;
         }
         _linkedToLamp = false;
      }
      
      public function removeLampSmokes(isThief:Boolean = false, stopGenie:Boolean = false) : void
      {
         var emitter2D:Emitter2D = null;
         var type:String = null;
         if(_tailSmoke)
         {
            emitter2D = _tailSmoke.get(Emitter).emitter;
            emitter2D.removeAction(_gravityWell);
            emitter2D.removeInitializer(_velocityTail);
            emitter2D.removeInitializer(_lifetimeTail);
            emitter2D.removeAction(_fadeTail);
            emitter2D.removeAction(_scaleTail);
            emitter2D.removeAction(_deathZoneTail);
            setIdleValues();
            emitter2D.addInitializer(_velocityTail);
            emitter2D.addInitializer(_lifetimeTail);
            emitter2D.addAction(_fadeTail);
            emitter2D.addAction(_scaleTail);
            if(!PlatformUtils.isDesktop || stopGenie)
            {
               type = isThief ? "thief_tail_smoke" : "jinn_tail_smoke";
               _tailSmoke.remove(Parent);
               emitter2D.counter = new ZeroCounter();
               _smokePool.release(_tailSmoke,type);
               _tailSmoke = null;
            }
         }
      }
   }
}

