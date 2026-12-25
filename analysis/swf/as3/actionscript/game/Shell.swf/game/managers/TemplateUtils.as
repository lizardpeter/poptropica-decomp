package game.managers
{
   import ash.core.Entity;
   import engine.creators.EntityCreator;
   import engine.group.Group;
   
   public class TemplateUtils
   {
      
      public function TemplateUtils()
      {
         super();
      }
      
      public static function addFromTemplate(param1:Array, param2:Entity, param3:Group, param4:Function = null) : void
      {
         var _loc5_:XML = null;
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = param1[_loc6_];
            if(param4 != null)
            {
               param4(_loc5_);
            }
            EntityCreator.addComponents(_loc5_,param2);
            EntityCreator.addSystems(_loc5_,param3);
            _loc6_++;
         }
      }
      
      public static function addComponentsFromTemplate(param1:Array, param2:Entity, param3:Function = null) : void
      {
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            if(param3 != null)
            {
               param3(_loc4_);
            }
            EntityCreator.addComponents(_loc4_,param2);
            _loc5_++;
         }
      }
      
      public static function addSystemsFromTemplate(param1:Array, param2:Group, param3:Function = null) : void
      {
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            if(param3 != null)
            {
               param3(_loc4_);
            }
            EntityCreator.addSystems(_loc4_,param2);
            _loc5_++;
         }
      }
   }
}

