package game.data.specialAbility.islands.poptropicon
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.util.Command;
   import fl.motion.easing.Quadratic;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.HazardCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.Hazard;
   import game.components.hit.ValidHit;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.creators.entity.AnimationSlotCreator;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.DrawBow;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.arab2.treasureKeep.particles.GoldSparkle;
   import game.scenes.con3.Con3Events;
   import game.scenes.con3.shared.WrappedSignal;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TweenUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class ShootBow extends SpecialAbility
   {
      
      public var required:Array = ["arrowPath"];
      
      public var _arrowPath:String;
      
      public var _targetId:String = "target";
      
      public var _speed:Number = 900;
      
      public var _offsetX:Number = 1;
      
      public var _offsetY:Number = 1;
      
      public var _lifetime:Number = 3;
      
      public var charged:Boolean = false;
      
      private var _arrowClip:MovieClip;
      
      private var _arrow:Entity;
      
      private var _arrowSequence:BitmapSequence;
      
      private var _loaded:Boolean;
      
      private var _shooting:Boolean;
      
      private var _timer:Number;
      
      private var currentHit:CurrentHit;
      
      private var _events:Con3Events;
      
      private var _sparkClip:MovieClip;
      
      private var sparkEmitter:Entity;
      
      private var bowTimeline:Entity;
      
      private const WHOOSH:String = "effects/arrow_whoosh_01.mp3";
      
      private const DRAW:String = "effects/wood_creak_03.mp3";
      
      private const FIRE:String = "effects/arrow_whoosh_01.mp3";
      
      private const HIT:String = "effects/arrow_01.mp3";
      
      private const CRYSTAL_HIT:String = "effects/electric_glass_break_01.mp3";
      
      public function ShootBow()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         var button:Button = null;
         super.init(node);
         var bowButton:Entity = super.group.getEntityById("bowButton");
         if(bowButton)
         {
            button = bowButton.get(Button);
            button.isSelected = true;
         }
         bowTimeline = SkinUtils.getSkinPartEntity(node.entity,"item");
         setPoweredBow();
         super.loadAsset(_arrowPath,loadComplete);
         if(charged)
         {
            super.loadAsset("scenes/arab2/shared/glint_particle.swf",setupArrowSpark);
         }
      }
      
      private function setPoweredBow() : void
      {
         var clip:MovieClip = Display(bowTimeline.get(Display)).displayObject;
         charged = super.shellApi.checkEvent("weapons_powered_up");
         if(charged)
         {
            clip["normal"].visible = false;
            clip["normal"].alpha = 0;
         }
         else
         {
            clip["powered"].visible = false;
            clip["powered"].alpha = 0;
         }
      }
      
      private function setupArrowSpark(Clip:MovieClip) : void
      {
         if(Clip)
         {
            _sparkClip = Clip;
         }
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         _arrowClip = clip;
         _loaded = true;
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var rigAnim:RigAnimation = null;
         var animationSlot:Entity = null;
         if(_arrowPath && CharUtils.getStateType(node.entity) == "stand" && !data.isActive)
         {
            if(_loaded)
            {
               super.setActive(true);
               SceneUtil.lockInput(super.group,true);
               rigAnim = CharUtils.getRigAnim(node.entity,1);
               if(rigAnim == null)
               {
                  animationSlot = AnimationSlotCreator.create(node.entity);
                  rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
               }
               rigAnim.next = DrawBow;
               rigAnim.addParts("hand1","arm1","hand2","arm2");
               CharUtils.getTimeline(node.entity,1).handleLabel("raised",drawBow);
            }
         }
      }
      
      private function drawBow() : void
      {
         var hand:Entity = null;
         var handSpatial:Spatial = null;
         var avatar:DisplayObject = null;
         var point:Point = null;
         var dir:Number = NaN;
         var spatial:Spatial = null;
         var motion:Motion = null;
         if(_loaded && bowTimeline.has(Timeline))
         {
            Timeline(bowTimeline.get(Timeline)).gotoAndPlay("draw");
            Timeline(bowTimeline.get(Timeline)).handleLabel("fire",shoot);
            if(!_arrow)
            {
               if(!_arrowSequence)
               {
                  _arrowSequence = BitmapTimelineCreator.createSequence(_arrowClip,true,PerformanceUtils.defaultBitmapQuality);
               }
               _arrow = makeTimeline(_arrowClip,super.entity.get(Display).container,false,_arrowSequence);
               _arrow.add(new Sleep(false,true));
               if(charged)
               {
                  Timeline(_arrow.get(Timeline)).gotoAndStop("super");
               }
               else
               {
                  Timeline(_arrow.get(Timeline)).gotoAndStop("norm");
               }
               currentHit = new CurrentHit();
               _arrow.add(currentHit);
               _arrow.add(new WallCollider());
               _arrow.add(new BitmapCollider());
               _arrow.add(new SceneCollider());
               _arrow.add(new ValidHit("wall","ceiling","tab_blocker1","tab_blocker2","tab_blocker3","target0","target1","target2","target3","target4","target5","target6","target_core","barrierW0","barrierW1","barrierW2","force_shield","laserhit_1_1","laserhit_1_2","laserhit_1_3","laserhit_2_1","laserhit_2_2","laserhit_3_1","laserhit_4_1","laserhit_4_2","laserhit_5_1","laserhit_5_2","laserhit_6_1","laserhit_6_2","barrier0_shield","barrier1_shield","barrier2_shield","barrier3_shield","barrier4_shield"));
            }
            else
            {
               Sleep(_arrow.get(Sleep)).sleeping = false;
               Display(_arrow.get(Display)).alpha = 1;
               CurrentHit(_arrow.get(CurrentHit)).hit = null;
            }
            hand = CharUtils.getJoint(super.entity,"hand2");
            handSpatial = hand.get(Spatial);
            avatar = DisplayObject(super.entity.get(Display).displayObject);
            point = new Point(handSpatial.x - _offsetX / avatar.scaleY - avatar.width + 10,handSpatial.y + _offsetY / avatar.scaleY);
            point = avatar.localToGlobal(point);
            point = avatar.parent.globalToLocal(point);
            dir = 1;
            if(super.entity.get(Spatial).scaleX > 0)
            {
               dir = -1;
            }
            spatial = _arrow.get(Spatial);
            motion = _arrow.get(Motion);
            spatial.x = point.x;
            spatial.y = point.y;
            if(dir == 1)
            {
               _arrow.get(Spatial).rotation = 0;
               motion.velocity = new Point(-425,0);
            }
            else
            {
               _arrow.get(Spatial).rotation = 180;
               motion.velocity = new Point(425,0);
            }
            AudioUtils.play(super.group,DRAW,1,false,null,null,1.1);
         }
         else
         {
            super.setActive(true);
            SceneUtil.lockInput(super.group,false);
            SceneUtil.setCameraTarget(super.group as Scene,super.entity);
         }
      }
      
      private function shoot() : void
      {
         _shooting = true;
         _arrow.add(new HazardCollider());
         var dir:Number = 1;
         if(super.entity.get(Spatial).scaleX > 0)
         {
            dir = -1;
         }
         var motion:Motion = _arrow.get(Motion);
         if(dir == 1)
         {
            motion.velocity = new Point(_speed,0);
         }
         else
         {
            motion.velocity = new Point(-_speed,0);
         }
         _timer = 0;
         if(charged == true)
         {
            addArrowParticles();
            SceneUtil.lockInput(super.group,false);
         }
         else
         {
            SceneUtil.setCameraTarget(super.group as Scene,_arrow);
         }
         AudioUtils.play(super.group,FIRE,1,false,null,null,1.1);
      }
      
      private function addArrowParticles() : void
      {
         var sparks:Emitter2D = null;
         var bitmapData:BitmapData = null;
         if(_arrow)
         {
            sparks = new Emitter2D();
            sparks.counter = new Steady(15);
            bitmapData = BitmapUtils.createBitmapData(_sparkClip);
            sparks.addInitializer(new ImageClass(GoldSparkle,[bitmapData],true));
            sparks.addInitializer(new AlphaInit(0.8,1));
            sparks.addInitializer(new Position(new RectangleZone(-30,-5,5,5)));
            sparks.addInitializer(new Lifetime(0.3,0.6));
            sparks.addAction(new Age(Quadratic.easeIn));
            sparks.addAction(new Move());
            sparks.addAction(new Accelerate(0,110));
            sparks.addAction(new RandomDrift(0,100));
            sparks.addAction(new Fade(1,0));
            sparkEmitter = EmitterCreator.create(super.group,super.entity.get(Display).container,sparks,0,0,_arrow,"star",_arrow.get(Spatial));
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         if(_arrow && _shooting)
         {
            if(_timer < _lifetime)
            {
               _timer += time;
               hitTest(time);
            }
            else
            {
               _timer = 0;
               clearArrow(_arrow);
            }
         }
      }
      
      private function hitTest(time:Number) : void
      {
         var id:String = null;
         var hit:Boolean = false;
         if(currentHit.hit)
         {
            id = Id(currentHit.hit.get(Id)).id;
            if(id.substr(0,_targetId.length) == _targetId)
            {
               destroyTarget(currentHit.hit);
            }
            else if(currentHit.hit.has(Hazard))
            {
               clearArrow(_arrow);
            }
            else
            {
               reset();
            }
            if(id == "target_core")
            {
               AudioUtils.play(super.group,CRYSTAL_HIT,1,false,null,null,1.1);
            }
            else
            {
               AudioUtils.play(super.group,HIT,1,false,null,null,1.1);
            }
         }
      }
      
      private function destroyTarget(target:Entity) : void
      {
         var sig:WrappedSignal = target.get(WrappedSignal);
         if(sig && sig.signal.numListeners > 0)
         {
            sig.signal.dispatch(target);
            reset(false);
         }
         else
         {
            reset();
         }
      }
      
      private function reset(returnCamera:Boolean = true) : void
      {
         var motion:Motion = null;
         var arrowMotion:Motion = null;
         _shooting = false;
         if(currentHit.hit.has(Motion))
         {
            motion = currentHit.hit.get(Motion);
            arrowMotion = _arrow.get(Motion);
            arrowMotion.velocity.x = motion.velocity.x;
            arrowMotion.velocity.y = motion.velocity.y;
         }
         if(charged)
         {
            TweenUtils.entityTo(_arrow,Display,0.6,{
               "alpha":0,
               "onComplete":Command.create(clearArrow,_arrow,false)
            },"",0.2);
         }
         else
         {
            TweenUtils.entityTo(_arrow,Display,2,{
               "alpha":0,
               "onComplete":Command.create(clearArrow,_arrow,returnCamera)
            },"",0.4);
         }
         if(sparkEmitter && sparkEmitter.has(Emitter))
         {
            Emitter(sparkEmitter.get(Emitter)).emitter.counter.stop();
         }
      }
      
      private function clearArrow(arrow:Entity, returnCamera:Boolean = true) : void
      {
         var id:Id = null;
         if(returnCamera)
         {
            if(currentHit.hit)
            {
               id = currentHit.hit.get(Id);
               if(id.id != "target_core")
               {
                  SceneUtil.lockInput(super.group,false);
                  SceneUtil.setCameraTarget(super.group as Scene,super.entity);
               }
            }
            else
            {
               SceneUtil.lockInput(super.group,false);
               SceneUtil.setCameraTarget(super.group as Scene,super.entity);
            }
         }
         Sleep(arrow.get(Sleep)).sleeping = true;
         _shooting = false;
         MotionUtils.zeroMotion(arrow);
         super.setActive(false);
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         var button:Button = null;
         if(_arrow)
         {
            super.group.removeEntity(_arrow);
         }
         if(_arrowSequence)
         {
            _arrowSequence.destroy();
            _arrowSequence = null;
         }
         var bowButton:Entity = super.group.getEntityById("bowButton");
         if(bowButton)
         {
            button = bowButton.get(Button);
            button.isSelected = false;
         }
      }
      
      private function makeTimeline(clip:MovieClip, container:DisplayObjectContainer, play:Boolean = true, seq:BitmapSequence = null) : Entity
      {
         var target:Entity = EntityUtils.createMovingTimelineEntity(super.group,clip,container,play);
         return BitmapTimelineCreator.convertToBitmapTimeline(target,clip,true,seq,PerformanceUtils.defaultBitmapQuality);
      }
   }
}

