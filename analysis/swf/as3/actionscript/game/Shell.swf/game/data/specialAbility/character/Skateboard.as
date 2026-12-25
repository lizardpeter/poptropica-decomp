package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.data.animation.entity.character.Jump;
   import game.data.animation.entity.character.Stand;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CameraGroup;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.common.initializers.ChooseInitializer;
   import org.flintparticles.common.initializers.ExternalImage;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class Skateboard extends SpecialAbility
   {
      
      private const SKATEBOARD_OFFSET:Number = 108;
      
      public var _swfPath:String;
      
      public var _speedY:Number = -15;
      
      public var _accelY:Number = 0.5;
      
      public var _offsetY:Number = 25;
      
      public var _maxSpeedH:Number = 25;
      
      public var _accelH:Number = 0.1;
      
      public var _maxRuns:Number = 2;
      
      public var _particlesOffsetX:Number = 70;
      
      public var _particlesOffsetY:Number = 22;
      
      public var _particlesRadius:Number = 4;
      
      public var _particlesPath:String;
      
      public var _particlesClass:Class;
      
      private var skateboardEntity:Entity;
      
      private var startY:Number;
      
      private var startX:Number;
      
      private var count:Number;
      
      private var jumping:Boolean = false;
      
      private var skating:Boolean = false;
      
      private var skateboard:MovieClip;
      
      private var direction:Number;
      
      private var runs:Number;
      
      private var savedMotion:Motion;
      
      private var savedBounds:MotionBounds;
      
      private var emitter:Object;
      
      private var emitterEntity:Entity;
      
      private var particleClip:MovieClip;
      
      public function Skateboard()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(!super.data.isActive && CharUtils.getStateType(entity) == "stand")
         {
            jumping = false;
            skating = false;
            count = 0;
            runs = 0;
            super.setActive(true);
            CharUtils.lockControls(entity,true,true);
            SceneUtil.lockInput(group,true);
            super.loadAsset(_swfPath,loadComplete);
         }
      }
      
      protected function loadComplete(clip:MovieClip) : void
      {
         if(clip == null)
         {
            return;
         }
         entity.get(Display).displayObject.addChild(clip);
         skateboard = clip;
         if(clip.totalFrames > 1)
         {
            skateboardEntity = TimelineUtils.convertClip(clip,group);
         }
         else
         {
            skateboardEntity = EntityUtils.createDisplayEntity(group,clip);
         }
         clip.scaleX = clip.scaleY = 2.7777777777777777;
         clip.y = 108;
         var itemPart:Entity = CharUtils.getPart(entity,"item");
         itemPart.get(Display).visible = false;
         var playerSpatial:Spatial = super.entity.get(Spatial);
         direction = playerSpatial.scaleX > 0 ? -1 : 1;
         startX = playerSpatial.x;
         startY = playerSpatial.y;
         jumping = true;
         CharUtils.setAnim(entity,Jump);
         savedMotion = entity.get(Motion);
         entity.remove(Motion);
         savedBounds = entity.get(MotionBounds);
         entity.remove(MotionBounds);
         if(_particlesPath)
         {
            super.loadAsset(_particlesPath,loadParticlesComplete);
         }
      }
      
      protected function loadParticlesComplete(clip:MovieClip) : void
      {
         particleClip = clip;
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var offset:Number = NaN;
         var cameraGroup:CameraGroup = null;
         var newSpeed:Number = NaN;
         var spatial:Spatial = entity.get(Spatial);
         if(jumping)
         {
            count++;
            offset = count * _speedY + count * count * _accelY;
            spatial.y = startY + offset;
            skateboard.y = 108 + 2.7777777777777777 * (startY - spatial.y);
            if(count > 2 && spatial.y >= startY - _offsetY)
            {
               jumping = false;
               skating = true;
               count = 0;
               spatial.y = startY - _offsetY;
               skateboard.y = 108 + 2.7777777777777777 * _offsetY;
               cameraGroup = group.getGroupById("cameraGroup") as CameraGroup;
               if(cameraGroup)
               {
                  cameraGroup.target = new Spatial(startX,startY);
               }
               if(skateboardEntity.get(Timeline))
               {
                  skateboardEntity.get(Timeline).gotoAndPlay(1);
               }
               CharUtils.setAnim(entity,Stand);
               if(_particlesClass && particleClip)
               {
                  emitter = new _particlesClass();
                  emitter.addInitializer(new ChooseInitializer([new ExternalImage(super.shellApi.assetPrefix + _particlesPath,true)]));
                  emitter.init(entity.get(Spatial),_particlesOffsetX,_particlesOffsetY,_particlesRadius);
                  emitterEntity = EmitterCreator.create(group,entity.get(Display).container,emitter as Emitter2D,0,0,entity,"skateboard_sparks",entity.get(Spatial));
               }
            }
         }
         else if(skating)
         {
            count++;
            skateboard.y = 108 + 2.7777777777777777 * _offsetY;
            spatial.y = startY - _offsetY;
            newSpeed = count * count * _accelH;
            if(newSpeed > _maxSpeedH)
            {
               newSpeed = _maxSpeedH;
            }
            spatial.x += newSpeed * direction;
            if(Math.abs(spatial._x - startX) > shellApi.viewportWidth)
            {
               runs += 0.5;
               direction *= -1;
               spatial.scaleX *= -1;
            }
            if(runs == _maxRuns && Math.abs(spatial._x - startX) < _maxSpeedH)
            {
               spatial._y = startY;
               spatial._x = startX;
               endAnim();
            }
         }
         super.update(node,time);
      }
      
      private function endAnim() : void
      {
         CharUtils.getPart(entity,"item").get(Display).visible = true;
         CharUtils.lockControls(entity,false,false);
         CharUtils.stateDrivenOn(entity);
         SceneUtil.lockInput(group,false);
         entity.get(Display).displayObject.removeChild(skateboard);
         SceneUtil.setCameraTarget(Scene(group),entity);
         entity.add(savedMotion);
         entity.add(savedBounds);
         super.setActive(false);
         if(emitter)
         {
            emitter.counter.stop();
            group.removeEntity(emitterEntity);
         }
      }
   }
}

