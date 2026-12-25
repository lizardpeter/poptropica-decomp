package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.motion.nape.NapeSpace;
   import game.creators.motion.nape.NapeCreator;
   import game.systems.motion.nape.NapeInputPivotJointSystem;
   import game.systems.motion.nape.NapeSpaceSystem;
   import game.systems.motion.nape.NapeSyncToPositionSystem;
   import game.systems.motion.nape.PositionSyncToNapeSystem;
   import game.util.MotionUtils;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Polygon;
   import nape.space.Space;
   
   public class NapeGroup extends Group
   {
      
      public static const GROUP_ID:String = "napeGroup";
      
      public var floor:Body;
      
      private var _creator:NapeCreator;
      
      private var _space:Space;
      
      public function NapeGroup()
      {
         super();
         super.id = "napeGroup";
      }
      
      override public function destroy() : void
      {
         _creator = null;
         _space = null;
         super.destroy();
      }
      
      public function setupGameScene(param1:GameScene, param2:Boolean = false) : void
      {
         var _loc6_:DisplayObjectContainer = null;
         var _loc10_:Entity = null;
         var _loc8_:Display = null;
         var _loc3_:DisplayObjectContainer = null;
         param1.addChildGroup(this);
         _creator = new NapeCreator();
         var _loc5_:int = param1.sceneData.bounds.width;
         var _loc9_:int = param1.sceneData.bounds.height;
         var _loc7_:int = MotionUtils.GRAVITY;
         if(param2)
         {
            _loc10_ = param1.getEntityById("background");
            if(_loc10_ == null)
            {
               _loc6_ = param1.hitContainer;
            }
            else
            {
               _loc6_ = new Sprite();
               _loc8_ = _loc10_.get(Display);
               _loc8_.alpha = 0.4;
               _loc3_ = _loc8_.displayObject;
               _loc3_.addChildAt(_loc6_,_loc3_.numChildren - 1);
            }
         }
         var _loc4_:Entity = _creator.createNapeSpace(_loc7_,_loc5_,_loc9_,_loc6_);
         super.addEntity(_loc4_);
         _space = _loc4_.get(NapeSpace).space;
         addBounds(new Rectangle(0,0,_loc5_,_loc9_),_space);
         addSystems();
      }
      
      public function addSystems(param1:Group = null) : void
      {
         if(param1 == null)
         {
            param1 = this;
         }
         param1.addSystem(new NapeSpaceSystem(),10);
         param1.addSystem(new PositionSyncToNapeSystem(),15);
         param1.addSystem(new NapeInputPivotJointSystem(),14);
         param1.addSystem(new NapeSyncToPositionSystem(),15);
      }
      
      public function addBounds(param1:Rectangle, param2:Space) : void
      {
         var _loc4_:Body = new Body(BodyType.STATIC);
         var _loc3_:Number = 1;
         _loc4_.shapes.add(new Polygon(Polygon.rect(0,0,param1.width,_loc3_)));
         _loc4_.shapes.add(new Polygon(Polygon.rect(param1.width,0,_loc3_,param1.height)));
         _loc4_.shapes.add(new Polygon(Polygon.rect(0,0,_loc3_,param1.height)));
         _loc4_.shapes.add(new Polygon(Polygon.rect(0,param1.height,param1.width,_loc3_)));
         _loc4_.space = param2;
         this.floor = _loc4_;
      }
      
      public function makeNapeCollider(param1:Entity, param2:Body) : void
      {
         _creator.makeNapeCollider(param1,param2,_space);
      }
      
      public function get creator() : NapeCreator
      {
         return _creator;
      }
      
      public function get space() : Space
      {
         return _space;
      }
   }
}

