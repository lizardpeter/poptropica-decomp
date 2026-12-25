package game.creators.motion.nape
{
   import ash.core.Entity;
   import com.poptropica.Assert;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import game.components.motion.nape.NapeMotion;
   import game.components.motion.nape.NapePivotJoint;
   import game.components.motion.nape.NapeSpace;
   import game.components.motion.nape.NapeSyncToPosition;
   import game.components.motion.nape.PositionSyncToNape;
   import nape.constraint.PivotJoint;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.space.Space;
   import nape.util.BitmapDebug;
   import nape.util.Debug;
   
   public class NapeCreator
   {
      
      public static const SPACE_ENTITY:String = "napeSpace";
      
      public static const INPUT_ENTITY:String = "napeInput";
      
      public function NapeCreator()
      {
         super();
      }
      
      public function createNapeSpace(param1:Number, param2:Number = 0, param3:Number = 0, param4:DisplayObjectContainer = null) : Entity
      {
         var _loc7_:Entity = new Entity();
         var _loc6_:Vec2 = Vec2.weak(0,param1);
         var _loc8_:Space = new Space(_loc6_);
         var _loc5_:Debug = null;
         if(param4 != null)
         {
            Assert.assert(param2 != 0 && param3 != 0,"Debug area must be greater than zero for debugging.");
            _loc5_ = new BitmapDebug(param2,param3,0);
            _loc5_.drawConstraints = true;
            param4.addChild(_loc5_.display);
         }
         _loc7_.add(new NapeSpace(_loc8_,_loc5_));
         _loc7_.add(new Id("napeSpace"));
         return _loc7_;
      }
      
      public function createNapeObject(param1:Number, param2:Number, param3:Space, param4:Body, param5:String = null) : Entity
      {
         var _loc6_:Entity = new Entity();
         param4.position.setxy(param1,param2);
         param4.space = param3;
         _loc6_.add(new NapeMotion(param4));
         _loc6_.add(new Spatial(param1,param2));
         _loc6_.add(new Motion());
         _loc6_.add(new PositionSyncToNape());
         if(param5 != null)
         {
            _loc6_.add(new Id(param5));
         }
         return _loc6_;
      }
      
      public function createNapeCollider(param1:Number, param2:Number, param3:Space, param4:Body, param5:String = null) : Entity
      {
         var _loc6_:Entity = new Entity();
         param4.position.setxy(param1,param2);
         param4.space = param3;
         _loc6_.add(new NapeMotion(param4));
         _loc6_.add(new Spatial(param1,param2));
         _loc6_.add(new Motion());
         _loc6_.add(new NapeSyncToPosition());
         if(param5 != null)
         {
            _loc6_.add(new Id(param5));
         }
         return _loc6_;
      }
      
      public function makeNapeCollider(param1:Entity, param2:Body, param3:Space = null) : void
      {
         if(param3 != null)
         {
            param2.space = param3;
         }
         param1.add(new NapeMotion(param2));
         param1.add(new NapeSyncToPosition());
         if(param1.get(Motion) == null)
         {
            param1.add(new Motion());
         }
         if(param1.get(Spatial) == null)
         {
            param1.add(new Spatial());
         }
         var _loc4_:Spatial = param1.get(Spatial);
         if(_loc4_)
         {
            param2.position.x = _loc4_.x;
            param2.position.y = _loc4_.y;
         }
      }
      
      public function createNapeInputPivotJoint(param1:Space, param2:Boolean = false) : Entity
      {
         var _loc4_:Entity = new Entity();
         var _loc3_:PivotJoint = new PivotJoint(param1.world,null,Vec2.weak(),Vec2.weak());
         _loc3_.space = param1;
         _loc3_.active = false;
         _loc3_.stiff = param2;
         _loc4_.add(new NapePivotJoint(_loc3_));
         _loc4_.add(new Id("napeInput"));
         return _loc4_;
      }
      
      public function cleanUpEntity(param1:Entity) : void
      {
      }
   }
}

