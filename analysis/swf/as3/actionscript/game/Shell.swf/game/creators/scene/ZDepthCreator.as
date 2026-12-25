package game.creators.scene
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.ZDepth;
   import game.components.entity.ZDepthControl;
   import game.systems.entity.ZDepthSystem;
   import game.util.EntityUtils;
   
   public class ZDepthCreator
   {
      
      private const CONTROL_ID:String = "z_control";
      
      public function ZDepthCreator()
      {
         super();
      }
      
      public function createZDepth(param1:Group, param2:DisplayObjectContainer) : Entity
      {
         var _loc3_:Entity = new Entity();
         _loc3_.add(new ZDepthControl());
         _loc3_.add(new Display(param2));
         _loc3_.add(new Id("z_control"));
         param1.addEntity(_loc3_);
         param1.addSystem(new ZDepthSystem());
         return _loc3_;
      }
      
      public function createZDepthEntity(param1:Group, param2:DisplayObjectContainer, param3:Number = NaN, param4:Entity = null) : Entity
      {
         var _loc6_:Entity = null;
         var _loc5_:ZDepth = null;
         if(!param4)
         {
            param4 = param1.getEntityById("z_control");
         }
         if(param4)
         {
            _loc6_ = EntityUtils.createSpatialEntity(param1,param2,Display(param4.get(Display)).displayObject);
            _loc5_ = new ZDepth(param3);
            _loc6_.add(_loc5_);
            return _loc6_;
         }
         trace("ZDepthCreator :: ZDepthControl has not yet been create, use ZDepthCreator.createZDepth prior to calling createZDepthEntity.");
         return null;
      }
      
      public function addZDepthEntity(param1:Entity, param2:int, param3:Entity = null, param4:Group = null) : void
      {
         var _loc5_:DisplayObjectContainer = null;
         var _loc7_:Display = null;
         var _loc6_:ZDepth = null;
         if(!param3)
         {
            if(!param4)
            {
               trace("ZDepthCreator :: Must pass either zControlEntity or group.");
               return;
            }
            param3 = param4.getEntityById("z_control");
         }
         if(param3)
         {
            _loc5_ = Display(param3.get(Display)).displayObject;
            _loc7_ = param1.get(Display);
            if(_loc7_)
            {
               _loc7_.setContainer(_loc5_);
            }
            else
            {
               trace("ZDepthCreator :: Entity must have a Display component.");
            }
            _loc6_ = new ZDepth(param2);
            param1.add(_loc6_);
         }
         else
         {
            trace("ZDepthCreator :: ZDepthControl has not yet been create, use ZDepthCreator.createZDepth prior to calling createZDepthEntity.");
         }
      }
   }
}

