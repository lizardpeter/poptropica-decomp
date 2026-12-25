package game.scenes.deepDive1.shared.creators
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.EntityType;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.audio.HitAudio;
   import game.components.entity.Parent;
   import game.components.entity.Sleep;
   import game.components.motion.Edge;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.RotateControl;
   import game.components.motion.RotateToVelocity;
   import game.components.motion.TargetEntity;
   import game.components.motion.TargetSpatial;
   import game.managers.EntityPool;
   import game.scene.template.AudioGroup;
   import game.scenes.deepDive1.shared.components.Spawn;
   import game.scenes.deepDive1.shared.data.FishData;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.Utils;
   
   public class SpawnFishCreator
   {
      
      public var target:Spatial;
      
      private var _pool:EntityPool;
      
      private var _group:Group;
      
      private var _container:DisplayObjectContainer;
      
      private var _total:Dictionary;
      
      private var _audioGroup:AudioGroup;
      
      public function SpawnFishCreator(group:Group, container:DisplayObjectContainer, pool:EntityPool)
      {
         super();
         _group = group;
         _container = container;
         _pool = pool;
         _total = new Dictionary();
      }
      
      public function createFromData(data:FishData, x:Number, y:Number, parent:Entity = null, childNumber:int = 0) : Entity
      {
         var motion:Motion = null;
         var spatial:Spatial = null;
         var sleep:Sleep = null;
         var type:EntityType = null;
         var randomVelocity:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var angle:Number = NaN;
         var rotToVel:RotateToVelocity = null;
         var motionControlBase:MotionControlBase = null;
         var rotateControl:RotateControl = null;
         var entity:Entity = _pool.request(data.type);
         var init:Boolean = false;
         if(!_total[data.type])
         {
            _total[data.type] = 0;
         }
         _total[data.type]++;
         var aimTarget:Spatial = this.target;
         if(parent)
         {
            aimTarget = parent.get(Spatial);
         }
         if(entity == null)
         {
            init = true;
            entity = new Entity();
            motion = new Motion();
            sleep = new Sleep();
            sleep.useEdgeForBounds = true;
            sleep.ignoreOffscreenSleep = data.ignoreOffscreenSleep;
            spatial = new Spatial();
            spatial.scale = data.scale;
            type = new EntityType(data.type);
            randomVelocity = Utils.randInRange(data.minVelocity,data.maxVelocity);
            dx = aimTarget.x - x;
            dy = aimTarget.y - y;
            angle = Math.atan2(dy,dx) + (data.targetOffset - Math.random() * (data.targetOffset * 2));
            spatial.rotation = angle * (180 / 3.141592653589793);
            motion.velocity.x = Math.cos(angle) * randomVelocity;
            motion.velocity.y = Math.sin(angle) * randomVelocity;
            if(data.asset != null)
            {
               _group.shellApi.loadFile(_group.shellApi.assetPrefix + data.asset,assetLoaded,entity,_container);
            }
            else if(data.clip != null)
            {
               entity.add(new Display(data.clip));
            }
            entity.add(spatial);
            entity.add(new Id(data.type + _total[data.type]));
            entity.add(new Audio());
            entity.add(new AudioRange(600,0.01,1));
            entity.add(new HitAudio());
            entity.add(sleep);
            entity.add(motion);
            entity.add(new Edge(200,200,200,200));
            entity.add(type);
            entity.add(new EntityType(data.type));
            rotToVel = new RotateToVelocity(0,0.7);
            rotToVel.pause = true;
            rotToVel.mirrorHorizontal = true;
            rotToVel.originY = spatial.scaleY;
            entity.add(rotToVel);
            if(data.component != null)
            {
               entity.add(new data.component());
            }
            if(data.followTarget)
            {
               motionControlBase = new MotionControlBase();
               motionControlBase.acceleration = data.acceleration;
               motionControlBase.freeMovement = true;
               motionControlBase.accelerate = true;
               entity.add(motionControlBase);
               entity.add(new MotionTarget());
               entity.add(new TargetEntity(0,0,aimTarget,false));
            }
            if(data.faceTarget)
            {
               entity.add(new TargetSpatial(aimTarget));
               rotateControl = new RotateControl();
               rotateControl.origin = spatial;
               rotateControl.ease = data.rotationEasing;
               entity.add(rotateControl);
            }
            _group.addEntity(entity);
         }
         else
         {
            motion = entity.get(Motion);
            sleep = entity.get(Sleep);
            sleep.sleeping = false;
            entity.ignoreGroupPause = false;
            sleep.ignoreOffscreenSleep = data.ignoreOffscreenSleep;
            spatial = entity.get(Spatial);
         }
         spatial.x = x;
         spatial.y = y;
         return entity;
      }
      
      public function releaseEntity(entity:Entity, releaseToPool:Boolean = true) : void
      {
         var parent:Parent = null;
         var spawn:Spawn = null;
         var sleep:Sleep = entity.get(Sleep);
         sleep.sleeping = true;
         entity.ignoreGroupPause = true;
         sleep.ignoreOffscreenSleep = true;
         var id:Id = entity.get(Id);
         var type:EntityType = entity.get(EntityType);
         var released:Boolean = false;
         if(releaseToPool)
         {
            if(_pool.release(entity,type.type))
            {
               released = true;
            }
         }
         else
         {
            released = true;
            _group.removeEntity(entity);
         }
         if(released)
         {
            parent = entity.get(Parent);
            if(parent)
            {
               spawn = parent.parent.get(Spawn);
               if(spawn)
               {
                  spawn.totalFromThisSpawn--;
               }
            }
            _total[type.type]--;
         }
      }
      
      private function assetLoaded(clip:MovieClip, entity:Entity, container:DisplayObjectContainer) : void
      {
         var spr:Sprite = DisplayUtils.convertToBitmapSprite(clip).sprite;
         container.addChild(spr);
         entity.add(new Display(spr,container));
         EntityUtils.getDisplay(entity).moveToBack();
         if(clip.totalFrames < 2 && clip.numChildren == 1)
         {
            DisplayUtils.convertToBitmapSprite(clip).sprite;
         }
         clip.mouseChildren = false;
         clip.mouseEnabled = false;
      }
      
      public function createOffscreenSpawn(entityType:String, data:FishData, group:Group, max:Number = 10, rate:Number = 0.5, target:Spatial = null, targetOffset:Number = 0) : Spawn
      {
         if(target == null)
         {
            target = group.shellApi.player.get(Spatial);
         }
         var entity:Entity = new Entity();
         entity.add(new Id(entityType));
         var spawn:Spawn = new Spawn(entityType,rate,new Rectangle(0,0,group.shellApi.viewportWidth,group.shellApi.viewportHeight),target,data);
         spawn.distanceFromAreaEdge = 100;
         spawn.max = max;
         spawn.targetOffset = targetOffset;
         entity.add(spawn);
         var spatial:Spatial = entity.get(Spatial);
         if(spatial == null)
         {
            spatial = new Spatial();
            entity.add(spatial);
         }
         group.addEntity(entity);
         return spawn;
      }
      
      public function getTotal(entityType:String = null) : int
      {
         var grandTotal:int = 0;
         if(entityType == null)
         {
            grandTotal = 0;
            for each(var typeTotal:int in _total)
            {
               grandTotal += typeTotal;
            }
            return grandTotal;
         }
         return _total[entityType];
      }
   }
}

