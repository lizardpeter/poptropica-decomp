package game.creators.motion
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.PlatformReboundCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.hit.CurrentHit;
   import game.components.hit.Platform;
   import game.components.hit.SceneObjectHit;
   import game.components.motion.Edge;
   import game.components.motion.Mass;
   import game.components.motion.SceneObjectMotion;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.util.MotionUtils;
   
   public class SceneObjectCreator
   {
      
      private const PLATFORM_HEIGHT:int = 30;
      
      private const PLATFORM_BUFFER:int = 12;
      
      public function SceneObjectCreator()
      {
         super();
      }
      
      public function create(param1:*, param2:Number = 0.7, param3:DisplayObjectContainer = null, param4:Number = NaN, param5:Number = NaN, param6:Motion = null, param7:SceneObjectMotion = null, param8:Rectangle = null, param9:Group = null, param10:Function = null, param11:Array = null, param12:Number = NaN, param13:Boolean = false) : Entity
      {
         var _loc16_:Edge = null;
         var _loc14_:PlatformReboundCollider = null;
         var _loc15_:int = 0;
         var _loc18_:Entity = new Entity();
         var _loc17_:Spatial = new Spatial();
         _loc17_.x = param4;
         _loc17_.y = param5;
         _loc18_.add(_loc17_);
         if(param9 != null)
         {
            param9.addEntity(_loc18_);
            param9.addSystem(new SceneObjectMotionSystem(),15);
         }
         if(param1 is DisplayObject)
         {
            _loc18_.add(new Display(param1));
            if(isNaN(param4) || isNaN(param5))
            {
               _loc17_.x = param1.x;
               _loc17_.y = param1.y;
            }
            _loc16_ = addEdge(param1,_loc18_);
            if(param13)
            {
               addPlatform(_loc18_,_loc16_);
            }
         }
         else if(param1 is String && param9 != null)
         {
            param9.shellApi.loadFile(param9.shellApi.assetPrefix + param1,assetLoaded,_loc18_,param3,param10,param13);
         }
         if(param6 == null)
         {
            param6 = new Motion();
            param6.friction = new Point(0,0);
            param6.maxVelocity = new Point(1000,1000);
            param6.minVelocity = new Point(0,0);
            param6.acceleration = new Point(0,MotionUtils.GRAVITY);
            param6.restVelocity = 100;
         }
         _loc18_.add(param6);
         if(param7 == null)
         {
            param7 = new SceneObjectMotion();
            param7.rotateByPlatform = false;
            param7.rotateByVelocity = true;
            param7.platformFriction = 200;
         }
         _loc18_.add(param7);
         if(!isNaN(param12))
         {
            _loc18_.add(new Mass(param12));
         }
         if(param11 == null)
         {
            _loc14_ = new PlatformReboundCollider();
            _loc14_.bounce = -param2;
            _loc18_.add(_loc14_);
            _loc18_.add(new SceneCollider());
         }
         else
         {
            _loc15_ = 0;
            while(_loc15_ < param11.length)
            {
               _loc18_.add(new param11[_loc15_]());
               _loc15_++;
            }
         }
         _loc18_.add(new BitmapCollider());
         _loc18_.add(new CurrentHit());
         if(param8 != null)
         {
            _loc18_.add(new MotionBounds(param8.clone()));
         }
         return _loc18_;
      }
      
      public function createBox(param1:*, param2:Number = 0, param3:DisplayObjectContainer = null, param4:Number = NaN, param5:Number = NaN, param6:Motion = null, param7:SceneObjectMotion = null, param8:Rectangle = null, param9:Group = null, param10:Function = null, param11:Array = null, param12:Number = NaN, param13:Boolean = true) : Entity
      {
         if(param7 == null)
         {
            param7 = new SceneObjectMotion();
            param7.rotateByPlatform = false;
            param7.rotateByVelocity = false;
            param7.platformFriction = 500;
         }
         var _loc14_:Entity = this.create(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         _loc14_.add(new SceneObjectHit(true,true));
         return _loc14_;
      }
      
      public function createCircle(param1:*, param2:Number = 0.7, param3:DisplayObjectContainer = null, param4:Number = NaN, param5:Number = NaN, param6:Motion = null, param7:SceneObjectMotion = null, param8:Rectangle = null, param9:Group = null, param10:Function = null, param11:Array = null, param12:Number = NaN, param13:Boolean = false) : Entity
      {
         if(param7 == null)
         {
            param7 = new SceneObjectMotion();
            param7.rotateByPlatform = false;
            param7.rotateByVelocity = true;
            param7.platformFriction = 200;
         }
         var _loc14_:Entity = this.create(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,false);
         _loc14_.add(new SceneObjectHit(true,param13));
         return _loc14_;
      }
      
      private function assetLoaded(param1:DisplayObjectContainer, param2:Entity, param3:DisplayObjectContainer, param4:Function, param5:Boolean = false) : void
      {
         var _loc6_:Edge = addEdge(param3.addChild(param1),param2);
         if(param5)
         {
            addPlatform(param2,_loc6_);
         }
         param2.add(new Display(param1));
         if(param4 != null)
         {
            param4.apply(null,[param2]);
         }
      }
      
      private function addEdge(param1:DisplayObject, param2:Entity) : Edge
      {
         var _loc4_:Rectangle = param1.getBounds(param1);
         var _loc3_:Edge = new Edge();
         _loc3_.unscaled.top = -(_loc4_.height * 0.5 - 2);
         _loc3_.unscaled.bottom = _loc4_.height * 0.5 - 2;
         _loc3_.unscaled.left = -(_loc4_.width * 0.5 - 2);
         _loc3_.unscaled.right = _loc4_.width * 0.5 - 2;
         param2.add(_loc3_);
         return _loc3_;
      }
      
      private function addPlatform(param1:Entity, param2:Edge = null) : void
      {
         if(param2 == null)
         {
            param2 = param1.get(Edge);
         }
         var _loc3_:Platform = new Platform();
         _loc3_.top = false;
         _loc3_.hitRect = new Rectangle(param2.unscaled.left - 12,param2.unscaled.top - 30 / 2,param2.unscaled.width + 12 * 2,30);
         param1.add(_loc3_);
      }
   }
}

