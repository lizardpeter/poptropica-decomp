package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.character.animation.RigAnimation;
   import game.creators.entity.AnimationSlotCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Salute;
   import game.data.animation.entity.character.custom.ShootArm;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.ConfettiBlast;
   import game.scene.template.PlatformerGameScene;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.ChooseInitializer;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class ShootGun extends SpecialAbility
   {
      
      public var required:Array = ["bulletPath"];
      
      public var _bulletPath:String;
      
      public var _speed:Number = 1800;
      
      public var _delay:Number = 0.5;
      
      public var _offsetX:Number = 40;
      
      public var _offsetY:Number = -13;
      
      public var _continuous:Boolean = false;
      
      public var _targetPrefix:String;
      
      public var _min:Number = 4;
      
      public var _max:Number = 7;
      
      public var _explodeSound:String;
      
      public var _colors:Array;
      
      private var _bullet:Entity;
      
      private var _loaded:Boolean;
      
      private var _bulletClip:MovieClip;
      
      private var _targets:Array;
      
      private var _startX:Number;
      
      private var _shooting:Boolean = false;
      
      public function ShootGun()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var animationSlot:Entity = null;
         _loaded = false;
         super.loadAsset(_bulletPath,loadComplete);
         var rigAnim:RigAnimation = CharUtils.getRigAnim(super.entity,1);
         if(rigAnim == null)
         {
            animationSlot = AnimationSlotCreator.create(super.entity);
            rigAnim = animationSlot.get(RigAnimation) as RigAnimation;
         }
         if(_continuous)
         {
            rigAnim.next = ShootArm;
         }
         else
         {
            rigAnim.next = Salute;
         }
         rigAnim.addParts("hand1","arm1");
         if(_continuous)
         {
            SceneUtil.addTimedEvent(super.group,new TimedEvent(_delay,0,shoot),"gunning");
         }
         else
         {
            CharUtils.getTimeline(super.entity,1).handleLabel("raised",shoot);
            SceneUtil.addTimedEvent(super.group,new TimedEvent(_delay,1,resetGun));
         }
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         var hitContainer:MovieClip = null;
         var i:int = 0;
         var child:DisplayObject = null;
         if(clip == null)
         {
            return;
         }
         super.setActive(true);
         _bulletClip = clip;
         _loaded = true;
         if(_targetPrefix)
         {
            hitContainer = MovieClip(PlatformerGameScene(super.group).hitContainer);
            _targets = [];
            for(i = hitContainer.numChildren - 1; i != -1; )
            {
               child = hitContainer.getChildAt(i);
               if(child.name.substr(0,_targetPrefix.length) == _targetPrefix)
               {
                  _targets.push(super.group.getEntityById(child.name));
               }
               i--;
            }
         }
      }
      
      private function shoot() : void
      {
         var handSpatial:Spatial = null;
         var avatar:DisplayObject = null;
         var point:Point = null;
         var dir:Number = NaN;
         var display:Display = null;
         var spatial:Spatial = null;
         var motion:Motion = null;
         var rotation:Number = NaN;
         var angle:Number = NaN;
         var firingSpeedX:Number = NaN;
         var firingSpeedY:Number = NaN;
         if(_loaded)
         {
            _shooting = true;
            handSpatial = CharUtils.getJoint(super.entity,"hand1").get(Spatial);
            avatar = DisplayObject(super.entity.get(Display).displayObject);
            point = new Point(handSpatial.x - _offsetX / avatar.scaleY,handSpatial.y + _offsetY / avatar.scaleY);
            point = avatar.localToGlobal(point);
            point = avatar.parent.globalToLocal(point);
            dir = 1;
            if(super.entity.get(Spatial).scaleX > 0)
            {
               dir = -1;
            }
            if(_bullet == null)
            {
               _bullet = new Entity();
               display = new Display(_bulletClip,super.entity.get(Display).container);
               _bullet.add(display);
               spatial = new Spatial();
               motion = new Motion();
               _bullet.add(spatial);
               _bullet.add(motion);
               super.group.addEntity(_bullet);
            }
            else
            {
               spatial = _bullet.get(Spatial);
               motion = _bullet.get(Motion);
            }
            spatial.x = point.x;
            spatial.y = point.y;
            _startX = point.x;
            rotation = Number(super.entity.get(Spatial).rotation);
            if(dir == 1)
            {
               rotation = 180 - rotation;
            }
            angle = rotation / 180 * 3.141592653589793;
            firingSpeedX = -_speed * Math.cos(angle);
            firingSpeedY = dir * _speed * Math.sin(angle);
            spatial.rotation = Math.atan2(firingSpeedY,firingSpeedX) * 180 / 3.141592653589793;
            motion.velocity = new Point(firingSpeedX,firingSpeedY);
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var len:int = 0;
         var beyond:Boolean = false;
         var avatarX:Number = NaN;
         var i:int = 0;
         var target:Entity = null;
         var spatial:Spatial = null;
         var explode:ConfettiBlast = null;
         var emitter:Entity = null;
         if(_targetPrefix && _targets.length != 0)
         {
            if(Math.abs(_bulletClip.x - _startX) > 480)
            {
               return;
            }
            len = int(_targets.length);
            beyond = true;
            avatarX = Number(super.entity.get(Spatial).x);
            for(i = len - 1; i != -1; )
            {
               target = _targets[i];
               spatial = target.get(Spatial);
               if(Math.abs(_bulletClip.x - spatial.x) < spatial.width && Math.abs(_bulletClip.y - spatial.y) < spatial.height)
               {
                  _targets.splice(i,1);
                  target.get(Display).visible = false;
                  super.group.removeEntity(target);
                  explode = new ConfettiBlast();
                  explode.init(_colors,30);
                  explode.addInitializer(new ChooseInitializer([new ImageClass(Blob,[_min,16777215],true),new ImageClass(Blob,[_max,16777215],true)]));
                  explode.addInitializer(new Lifetime(4,12));
                  explode.addInitializer(new Position(new DiscZone(new Point(0,0),2)));
                  explode.addAction(new Accelerate(0,500));
                  if(_explodeSound)
                  {
                     AudioUtils.play(super.group,_explodeSound);
                  }
                  emitter = EmitterCreator.create(super.group,PlatformerGameScene(super.group).hitContainer,explode,spatial.x,spatial.y,super.entity,"explode");
               }
               else if(beyond && avatarX < spatial.x)
               {
                  beyond = false;
               }
               i--;
            }
            if(beyond)
            {
               super.setActive(false);
               SceneUtil.getTimer(super.group,"gunning").active = false;
               CharUtils.getRigAnim(super.entity,1).manualEnd = true;
            }
         }
      }
      
      private function resetGun() : void
      {
         _shooting = false;
         super.group.removeEntity(_bullet);
         _bullet = null;
         super.setActive(false);
      }
   }
}

