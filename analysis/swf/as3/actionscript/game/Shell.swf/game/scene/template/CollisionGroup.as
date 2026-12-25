package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.hit.BitmapHitArea;
   import game.components.hit.Bounce;
   import game.components.hit.BounceWire;
   import game.components.hit.Ceiling;
   import game.components.hit.Climb;
   import game.components.hit.Hazard;
   import game.components.hit.Mover;
   import game.components.hit.Platform;
   import game.components.hit.PlatformRebound;
   import game.components.hit.Radial;
   import game.components.hit.Wall;
   import game.components.hit.Water;
   import game.components.hit.Zone;
   import game.components.render.Reflective;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.HitData;
   import game.data.scene.hit.HitParser;
   import game.systems.ParticleSystem;
   import game.systems.audio.HitAudioSystem;
   import game.systems.hit.BaseGroundHitSystem;
   import game.systems.hit.BitmapCollisionSystem;
   import game.systems.hit.BitmapPlatformCollisionSystem;
   import game.systems.hit.BounceHitSystem;
   import game.systems.hit.BounceWireSystem;
   import game.systems.hit.CeilingHitSystem;
   import game.systems.hit.ClimbHitSystem;
   import game.systems.hit.HazardHitSystem;
   import game.systems.hit.HitEntityListSystem;
   import game.systems.hit.MoverHitSystem;
   import game.systems.hit.MovingHitSystem;
   import game.systems.hit.PlatformHitSystem;
   import game.systems.hit.PlatformReboundHitSystem;
   import game.systems.hit.RadialHitSystem;
   import game.systems.hit.ResetColliderFlagSystem;
   import game.systems.hit.WallHitSystem;
   import game.systems.hit.WaterHitSystem;
   import game.systems.hit.ZoneHitSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.render.ReflectionSystem;
   import game.util.BitmapUtils;
   import game.util.ColorUtil;
   import game.util.PerformanceUtils;
   
   public class CollisionGroup extends Group
   {
      
      public static const GROUP_ID:String = "collisionGroup";
      
      public static const HITAREA_ENTITY_ID:String = "bitmapHitArea";
      
      public var allHitData:Dictionary;
      
      public var hitBitmapData:BitmapData;
      
      public var hitBitmapDataScale:Number = 0.5;
      
      public var hitBitmapOffsetX:Number = 0;
      
      public var hitBitmapOffsetY:Number = 0;
      
      private var _hitContainer:DisplayObjectContainer;
      
      public function CollisionGroup()
      {
         super();
         this.id = "collisionGroup";
      }
      
      override public function destroy() : void
      {
         if(this.hitBitmapData)
         {
            this.hitBitmapData.dispose();
         }
         this.hitBitmapData = null;
         _hitContainer = null;
         super.destroy();
      }
      
      public function setupScene(param1:Scene, param2:XML, param3:DisplayObjectContainer, param4:AudioGroup, param5:Boolean = false) : void
      {
         var _loc8_:BaseGroundHitSystem = null;
         var _loc6_:Dictionary = null;
         _hitContainer = param3;
         param1.addChildGroup(this);
         var _loc7_:Vector.<Class> = create(param2,param4,param5);
         addHitSystems(_loc7_,param1.sceneData.bounds.right,param1.sceneData.bounds.bottom,param5);
         if(allHitData["baseGround"] != null)
         {
            _loc8_ = super.parent.getSystem(BaseGroundHitSystem) as BaseGroundHitSystem;
            if(param4)
            {
               _loc6_ = param4.audioData;
               if(_loc6_)
               {
                  _loc6_ = _loc6_["baseGround"];
               }
               _loc8_.setBaseGroundHitData(allHitData["baseGround"],_loc6_);
            }
         }
      }
      
      public function create(param1:XML, param2:AudioGroup = null, param3:Boolean = false) : Vector.<Class>
      {
         var _loc4_:Dictionary = null;
         var _loc7_:HitCreator = new HitCreator();
         _loc7_.showHits = param3;
         var _loc6_:HitParser = new HitParser();
         var _loc5_:Vector.<Class> = new Vector.<Class>();
         if(param2 != null)
         {
            _loc4_ = param2.audioData;
         }
         this.allHitData = new Dictionary();
         if(param1 != null)
         {
            this.allHitData = _loc6_.parse(param1);
            _loc5_ = _loc7_.addBitmapHitsFromData(this.allHitData,super.parent,_loc4_);
         }
         return _loc5_.concat(_loc7_.addHitsFromContainer(_hitContainer,this.allHitData,super.parent,_loc4_));
      }
      
      public function createHitAreaEntity(param1:BitmapData, param2:Number, param3:Number, param4:Number) : Entity
      {
         var _loc6_:Entity = new Entity();
         _loc6_.add(new BitmapHitArea(param1));
         _loc6_.add(new Id("bitmapHitArea"));
         var _loc5_:Spatial = new Spatial(param3,param4);
         _loc5_.scale = param2;
         _loc6_.add(_loc5_);
         return _loc6_;
      }
      
      public function addHitSystems(param1:Vector.<Class>, param2:Number, param3:Number, param4:Boolean = false) : void
      {
         var _loc15_:Dictionary = null;
         var _loc21_:Dictionary = null;
         var _loc12_:Vector.<Vector.<uint>> = undefined;
         var _loc7_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc10_:uint = 0;
         var _loc6_:MovieClip = null;
         var _loc18_:Rectangle = null;
         var _loc13_:Entity = null;
         var _loc19_:BitmapPlatformCollisionSystem = null;
         var _loc5_:BitmapCollisionSystem = null;
         var _loc20_:Bitmap = null;
         var _loc17_:Class = null;
         var _loc14_:Number = NaN;
         var _loc11_:RadialHitSystem = null;
         super.parent.addSystem(new BoundsCheckSystem(),12);
         super.parent.addSystem(new BaseGroundHitSystem(),14);
         super.parent.addSystem(new ResetColliderFlagSystem(),11);
         super.parent.addSystem(new HitEntityListSystem(),14);
         super.parent.addSystem(new HitAudioSystem(),70);
         if(allHitData != null)
         {
            _loc15_ = new Dictionary();
            _loc21_ = new Dictionary();
            _loc12_ = new Vector.<Vector.<uint>>();
            _loc7_ = false;
            _loc9_ = false;
            _loc10_ = 0;
            for each(var _loc8_:HitData in allHitData)
            {
               if(_loc8_.color)
               {
                  _loc12_.push(ColorUtil.hexToRgb(_loc8_.color));
                  if(_loc8_.platform)
                  {
                     _loc9_ = true;
                     _loc15_[_loc8_.color] = _loc8_;
                     if(_loc8_.wrapX != 0)
                     {
                        _loc10_ = _loc8_.wrapX;
                     }
                  }
                  else
                  {
                     _loc7_ = true;
                     _loc21_[_loc8_.color] = _loc8_;
                  }
               }
            }
            if(_hitContainer.hasOwnProperty("bitmapHits"))
            {
               _loc6_ = _hitContainer["bitmapHits"];
            }
            if(_loc6_ != null && _loc6_.width != 0 && _loc6_.height != 0)
            {
               _loc18_ = _loc6_.getBounds(_loc6_);
               this.hitBitmapData = BitmapUtils.createBitmapData(_loc6_,this.hitBitmapDataScale);
               this.hitBitmapOffsetX = -_loc18_.left * this.hitBitmapDataScale;
               this.hitBitmapOffsetY = -_loc18_.top * this.hitBitmapDataScale;
               if(_loc6_.parent == _hitContainer)
               {
                  _hitContainer.removeChild(_loc6_);
               }
            }
            else
            {
               this.hitBitmapData = new BitmapData(1,1);
            }
            _loc13_ = createHitAreaEntity(this.hitBitmapData,this.hitBitmapDataScale,this.hitBitmapOffsetX,this.hitBitmapOffsetY);
            super.parent.addEntity(_loc13_);
            if(_loc9_)
            {
               _loc19_ = new BitmapPlatformCollisionSystem(_loc15_,_loc10_);
               super.parent.addSystem(_loc19_,12);
            }
            if(_loc7_)
            {
               _loc5_ = new BitmapCollisionSystem(_loc21_,_loc10_);
               super.parent.addSystem(_loc5_,12);
            }
            if(param4 && (_loc9_ || _loc7_))
            {
               _loc20_ = new Bitmap(this.hitBitmapData);
               _loc20_.alpha = 0.3;
               _hitContainer.addChild(_loc20_);
               _loc20_.x = -this.hitBitmapOffsetX / this.hitBitmapDataScale;
               _loc20_.y = -this.hitBitmapOffsetY / this.hitBitmapDataScale;
               _loc20_.scaleX = 1 / this.hitBitmapDataScale;
               _loc20_.scaleY = 1 / this.hitBitmapDataScale;
               if(_loc9_)
               {
                  _loc19_.canvas = new Sprite();
                  _hitContainer.addChild(_loc19_.canvas);
               }
               if(_loc7_)
               {
                  _loc5_.canvas = new Sprite();
                  _hitContainer.addChild(_loc5_.canvas);
               }
            }
         }
         var _loc16_:Number = param1.length;
         _loc14_ = _loc16_ - 1;
         while(_loc14_ >= 0)
         {
            switch(_loc17_ = param1[_loc14_])
            {
               case Platform:
                  super.parent.addSystem(new PlatformHitSystem(),12);
                  break;
               case PlatformRebound:
                  super.parent.addSystem(new PlatformReboundHitSystem(),12);
                  break;
               case Wall:
                  super.parent.addSystem(new WallHitSystem(),12);
                  break;
               case Ceiling:
                  super.parent.addSystem(new CeilingHitSystem(),12);
                  break;
               case Motion:
                  super.parent.addSystem(new MovingHitSystem(),10);
                  break;
               case Bounce:
                  super.parent.addSystem(new BounceHitSystem(),12);
                  break;
               case Climb:
                  super.parent.addSystem(new ClimbHitSystem(),12);
                  break;
               case Mover:
                  super.parent.addSystem(new MoverHitSystem(),13);
                  break;
               case Hazard:
                  super.parent.addSystem(new HazardHitSystem(),12);
                  break;
               case Water:
                  super.parent.addSystem(new WaterHitSystem(),15);
                  super.parent.addSystem(new ParticleSystem(),2);
                  break;
               case Zone:
                  super.parent.addSystem(new ZoneHitSystem(),12);
                  break;
               case Radial:
                  _loc11_ = new RadialHitSystem();
                  _loc11_.colors = _loc12_;
                  super.parent.addSystem(_loc11_,14);
                  if(param4)
                  {
                     _loc11_.canvas = new Sprite();
                     _hitContainer.addChild(_loc11_.canvas);
                  }
                  break;
               case BounceWire:
                  super.parent.addSystem(new BounceWireSystem(),12);
                  break;
               case Reflective:
                  if(PerformanceUtils.qualityLevel > 50)
                  {
                     super.parent.addSystem(new ReflectionSystem());
                  }
            }
            _loc14_--;
         }
      }
   }
}

