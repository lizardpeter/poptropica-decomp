package game.creators.entity
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.ParticleMovement;
   import game.components.entity.Parent;
   import game.components.motion.FollowTarget;
   import game.systems.ParticleMovementSystem;
   import game.systems.ParticleSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.util.EntityUtils;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.renderers.BitmapRenderer;
   import org.flintparticles.twoD.renderers.DisplayObjectRenderer;
   
   public class EmitterCreator
   {
      
      public function EmitterCreator()
      {
         super();
      }
      
      public static function create(param1:Group, param2:DisplayObjectContainer, param3:Emitter2D, param4:int = 0, param5:int = 0, param6:Entity = null, param7:String = null, param8:Spatial = null, param9:Boolean = true, param10:Boolean = false) : Entity
      {
         var _loc12_:SpatialOffset = null;
         var _loc13_:FollowTarget = null;
         var _loc14_:Entity = new Entity();
         _loc14_.add(new Spatial());
         var _loc16_:Emitter = new Emitter();
         _loc16_.emitter = param3;
         _loc14_.add(_loc16_);
         var _loc11_:Display = new Display();
         _loc11_.isStatic = true;
         _loc11_.displayObject = new DisplayObjectRenderer();
         DisplayObjectRenderer(_loc11_.displayObject).addEmitter(_loc16_.emitter);
         param2.addChild(_loc11_.displayObject);
         _loc14_.add(_loc11_);
         if(param8 == null && (param4 != 0 || param5 != 0))
         {
            _loc12_ = new SpatialOffset();
            _loc12_.x = param4;
            _loc12_.y = param5;
            _loc14_.add(_loc12_);
         }
         if(param6)
         {
            EntityUtils.addParentChild(_loc14_,param6);
         }
         var _loc15_:Id = new Id();
         _loc15_.id = "emitter";
         if(param7 != null)
         {
            _loc15_.id = param7;
         }
         _loc14_.add(_loc15_);
         if(param8)
         {
            _loc13_ = new FollowTarget();
            _loc13_.target = param8;
            _loc13_.rate = 1;
            if(param10)
            {
               _loc13_.allowXFlip = true;
            }
            if(param4 != 0 || param5 != 0)
            {
               _loc13_.offset = new Point(param4,param5);
            }
            _loc14_.add(_loc13_);
            if(!param1.getSystem(FollowTargetSystem))
            {
               param1.addSystem(new FollowTargetSystem(),10);
            }
         }
         _loc16_.start = param9;
         param1.addSystem(new ParticleSystem());
         param1.addEntity(_loc14_);
         return _loc14_;
      }
      
      public static function createSceneWide(param1:Scene, param2:Emitter2D, param3:Boolean = true) : Entity
      {
         var _loc4_:Entity = create(param1,param1.overlayContainer,param2,0,0);
         if(param3)
         {
            param1.addSystem(new ParticleMovementSystem(param1),114);
            _loc4_.add(new ParticleMovement());
         }
         return _loc4_;
      }
      
      public static function createBitmapRenderer(param1:Group, param2:DisplayObjectContainer, param3:BitmapRenderer, param4:Emitter2D, param5:int = 0, param6:int = 0, param7:Entity = null, param8:String = "", param9:Spatial = null, param10:Boolean = true) : Entity
      {
         var _loc13_:SpatialOffset = null;
         var _loc11_:Parent = null;
         var _loc16_:Id = null;
         var _loc14_:FollowTarget = null;
         var _loc15_:Entity = new Entity();
         _loc15_.add(new Spatial());
         var _loc17_:Emitter = new Emitter();
         _loc17_.emitter = param4;
         _loc15_.add(_loc17_);
         var _loc12_:Display = new Display();
         _loc12_.isStatic = true;
         _loc12_.displayObject = param3;
         BitmapRenderer(_loc12_.displayObject).addEmitter(_loc17_.emitter);
         param2.addChild(_loc12_.displayObject);
         _loc15_.add(_loc12_);
         if(param5 != 0 || param6 != 0)
         {
            _loc13_ = new SpatialOffset();
            _loc13_.x = param5;
            _loc13_.y = param6;
            _loc15_.add(_loc13_);
         }
         if(param7)
         {
            _loc11_ = new Parent();
            _loc11_.parent = param7;
            _loc15_.add(_loc11_);
         }
         if(param8 != "")
         {
            _loc16_ = new Id();
            _loc16_.id = param8;
            _loc15_.add(_loc16_);
         }
         if(param9)
         {
            _loc14_ = new FollowTarget();
            _loc14_.target = param9;
            _loc14_.rate = 1;
            _loc15_.add(_loc14_);
            if(!param1.getSystem(FollowTargetSystem))
            {
               param1.addSystem(new FollowTargetSystem(),10);
            }
         }
         _loc17_.start = param10;
         param1.addSystem(new ParticleSystem(),2);
         param1.addEntity(_loc15_);
         return _loc15_;
      }
   }
}

