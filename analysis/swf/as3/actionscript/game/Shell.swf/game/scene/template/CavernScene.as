package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Children;
   import game.components.entity.Sleep;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformCollider;
   import game.components.entity.collider.PlatformReboundCollider;
   import game.components.entity.collider.RectangularCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.SceneObjectCollider;
   import game.components.entity.collider.WallCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.Platform;
   import game.components.hit.SceneObjectHit;
   import game.components.hit.Wall;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.Mass;
   import game.components.motion.Proximity;
   import game.components.motion.SceneObjectMotion;
   import game.components.render.PlatformDepthCollider;
   import game.components.timeline.Timeline;
   import game.creators.motion.SceneObjectCreator;
   import game.scenes.cavern1.shared.components.Breakable;
   import game.scenes.cavern1.shared.components.Magnetic;
   import game.scenes.cavern1.shared.components.MagneticData;
   import game.scenes.cavern1.shared.systems.BreakableSystem;
   import game.scenes.cavern1.shared.systems.MagnetSystem;
   import game.systems.hit.SceneObjectHitRectSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.ProximitySystem;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.TimelineUtils;
   
   public class CavernScene extends PlatformerGameScene
   {
      
      public function CavernScene()
      {
         super();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         this.setupMagnetics();
      }
      
      private function setupMagnetics() : void
      {
         var entity:Entity = null;
         var index:int = 0;
         var child:DisplayObject = null;
         var isMovable:Boolean = false;
         var hit:SceneObjectHit = null;
         var motion:Motion = null;
         var sceneObjectMotion:SceneObjectMotion = null;
         var prox:Proximity = null;
         var edge:Edge = null;
         var sprite:Sprite = null;
         var plat:Entity = null;
         var follow:FollowTarget = null;
         var piece:Entity = null;
         var childIndex:int = 0;
         var nested:DisplayObject = null;
         this.addSystem(new MagnetSystem());
         this.addSystem(new FollowTargetSystem());
         this.addSystem(new MotionTargetSystem());
         this.addSystem(new DestinationSystem());
         this.addSystem(new ProximitySystem());
         this.addSystem(new BreakableSystem());
         addSystem(new SceneObjectHitRectSystem());
         player.add(new SceneObjectCollider());
         player.add(new RectangularCollider());
         player.add(new Mass(100));
         var sceneObjectCreator:SceneObjectCreator = new SceneObjectCreator();
         for(index = _hitContainer.numChildren - 1; index > -1; index--)
         {
            child = _hitContainer.getChildAt(index);
            if(child.name.indexOf("magnetic") > -1)
            {
               isMovable = false;
               if(child.name.indexOf("box") > -1)
               {
                  isMovable = true;
                  entity = sceneObjectCreator.createBox(child,0,null,child.x,child.y,null,null,null,this,null,null,NaN,isMovable);
                  entity.add(new SceneObjectCollider());
                  entity.add(new RectangularCollider());
                  entity.add(new PlatformCollider());
                  entity.add(new PlatformReboundCollider());
                  entity.add(new WallCollider());
                  entity.add(new SceneCollider());
                  entity.add(new BitmapCollider());
                  entity.add(new PlatformDepthCollider());
                  entity.add(new CurrentHit());
               }
               else
               {
                  if(child.name.indexOf("rock") <= -1)
                  {
                     continue;
                  }
                  isMovable = false;
                  entity = sceneObjectCreator.create(child,0,null,child.x,child.y,null,null,null,this,null,null,null,isMovable);
               }
               entity.add(new Id(child.name));
               entity.add(new Sleep());
               if(isMovable)
               {
                  hit = new SceneObjectHit(true,false);
                  hit.anchored = true;
               }
               entity.add(new MagneticData(1,child.width / 2));
               entity.add(new Magnetic(isMovable));
               if(!isMovable)
               {
                  motion = entity.get(Motion);
                  motion.maxVelocity.setTo(0,0);
               }
               else
               {
                  sceneObjectMotion = entity.get(SceneObjectMotion);
                  sceneObjectMotion.rotateByPlatform = true;
                  sceneObjectMotion.rotateByVelocity = false;
               }
            }
            else if(child.name.indexOf("glowWorm") > -1)
            {
               if(PlatformUtils.isMobileOS)
               {
                  convertContainer(child as DisplayObjectContainer);
               }
               entity = EntityUtils.createSpatialEntity(this,child);
               TimelineUtils.convertAllClips(child as MovieClip,entity,this);
               prox = new Proximity(400,player.get(Spatial));
               prox.entered.add(Command.create(setWormState,"close"));
               prox.exited.add(Command.create(setWormState,"idle"));
               entity.add(prox);
            }
            else if(child.name.indexOf("breakable") > -1)
            {
               if(PlatformUtils.isMobileOS)
               {
                  convertContainer(child as DisplayObjectContainer);
               }
               entity = sceneObjectCreator.create(child,0,null,child.x,child.y,null,null,null,this);
               edge = entity.get(Edge);
               Motion(entity.get(Motion)).parentMotionFactor = 0.5;
               sprite = new Sprite();
               sprite.graphics.beginFill(0,0);
               sprite.graphics.drawRect(edge.rectangle.left,-25,edge.rectangle.width,50);
               sprite.x = child.x;
               sprite.y = child.y + edge.rectangle.top;
               sprite.mouseChildren = sprite.mouseEnabled = false;
               plat = EntityUtils.createSpatialEntity(this,sprite,_hitContainer);
               follow = new FollowTarget(entity.get(Spatial));
               follow.offset = new Point(0,edge.rectangle.top);
               plat.add(follow).add(new Platform());
               entity.add(new PlatformCollider()).add(new Wall()).add(new Breakable(plat,0.25,100)).add(new Id(child.name));
               for(childIndex = MovieClip(child).numChildren - 1; childIndex > -1; )
               {
                  nested = MovieClip(child).getChildAt(childIndex);
                  piece = EntityUtils.createSpatialEntity(this,nested as DisplayObjectContainer);
                  motion = new Motion();
                  motion.rotationFriction = 360;
                  motion.friction = new Point(1000,1000);
                  piece.add(motion);
                  piece.add(new MotionBounds(nested.getBounds(nested)));
                  EntityUtils.addParentChild(piece,entity);
                  childIndex--;
               }
            }
         }
      }
      
      private function setWormState(entity:Entity, state:String) : void
      {
         var timeline:Timeline = null;
         var children:Children = entity.get(Children);
         var endLabel:String = state == "close" ? "endIdle" : "endClose";
         for each(var worm:Entity in children.children)
         {
            timeline = worm.get(Timeline);
            timeline.handleLabel(endLabel,Command.create(timeline.gotoAndPlay,state));
         }
      }
   }
}

