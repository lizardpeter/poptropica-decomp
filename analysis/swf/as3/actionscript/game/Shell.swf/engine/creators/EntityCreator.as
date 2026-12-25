package engine.creators
{
   import ash.core.Component;
   import ash.core.Entity;
   import ash.core.System;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.EntityUtils;
   
   public final class EntityCreator
   {
      
      public function EntityCreator()
      {
         super();
         throw new Error("EntityCreator is a static class. Do not instantiate.");
      }
      
      public static function createEntities(param1:XML, param2:Group) : Vector.<Entity>
      {
         var _loc3_:Vector.<Entity> = new Vector.<Entity>();
         var _loc4_:XMLList = param1.children();
         for each(var _loc5_:XML in _loc4_)
         {
            _loc3_.push(EntityCreator.createEntity(_loc5_,param2));
         }
         return _loc3_;
      }
      
      public static function createDisplayEntity(param1:DisplayObjectContainer, param2:String, param3:XML, param4:DisplayGroup, param5:Function = null) : Entity
      {
         var _loc6_:Entity = createEntity(param3,param4);
         if(param2 == null)
         {
            param2 = param3.attribute("url");
         }
         EntityUtils.loadAndSetToDisplay(param1,param2,_loc6_,param4,param5,false);
         return _loc6_;
      }
      
      public static function createEntity(param1:XML, param2:Group) : Entity
      {
         var _loc3_:String = param1.name;
         var _loc4_:Entity = param2.getEntityById(_loc3_);
         if(!_loc4_)
         {
            _loc4_ = new Entity(_loc3_);
            param2.addEntity(_loc4_);
         }
         EntityCreator.addComponents(param1,_loc4_);
         EntityCreator.addSystems(param1,param2);
         return _loc4_;
      }
      
      public static function addComponents(param1:XML, param2:Entity) : void
      {
         var _loc3_:XMLList = param1.children();
         for each(var _loc4_:XML in _loc3_)
         {
            if(_loc4_.name() == "component")
            {
               EntityCreator.addComponent(_loc4_,param2);
            }
         }
      }
      
      public static function addSystems(param1:XML, param2:Group) : void
      {
         var _loc4_:XMLList = param1.children();
         for each(var _loc3_:XML in _loc4_)
         {
            if(_loc3_.name() == "system")
            {
               EntityCreator.addSystem(_loc3_,param2);
            }
         }
      }
      
      public static function addComponent(param1:XML, param2:Entity) : void
      {
         var _loc3_:Component = EntityCreator.createComponent(param1);
         var _loc4_:String = ClassUtils.getNameByObject(_loc3_);
         var _loc5_:Class = ClassUtils.getClassByName(_loc4_);
         param2.add(_loc3_);
      }
      
      public static function addSystem(param1:XML, param2:Group) : void
      {
         var _loc4_:int = DataUtils.useNumber(param1.attribute("priority"),0);
         var _loc3_:System = ObjectCreator.create(param1);
         param2.addSystem(_loc3_,_loc4_);
      }
      
      public static function createComponents(param1:XML) : Vector.<Component>
      {
         var _loc3_:XMLList = null;
         var _loc2_:Vector.<Component> = new Vector.<Component>();
         if(param1.components)
         {
            _loc3_ = param1.components.children();
            for each(var _loc4_:XML in _loc3_)
            {
               _loc2_.push(EntityCreator.createComponent(_loc4_));
            }
         }
         return _loc2_;
      }
      
      public static function createComponent(param1:XML) : Component
      {
         return ObjectCreator.create(param1);
      }
   }
}

