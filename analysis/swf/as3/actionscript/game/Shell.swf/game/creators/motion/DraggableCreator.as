package game.creators.motion
{
   import ash.core.Entity;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.components.motion.Draggable;
   import game.creators.ui.ToolTipCreator;
   import game.systems.motion.DraggableSystem;
   import game.util.EntityUtils;
   
   public class DraggableCreator
   {
      
      public function DraggableCreator()
      {
         super();
      }
      
      public static function create(param1:Group, param2:DisplayObjectContainer, param3:DisplayObjectContainer = null) : Entity
      {
         param1.addSystem(new DraggableSystem());
         var _loc4_:Entity = EntityUtils.createSpatialEntity(param1,param2,param3);
         InteractionCreator.addToEntity(_loc4_,["down","up","releaseOutside"]);
         _loc4_.add(new Draggable());
         ToolTipCreator.addToEntity(_loc4_);
         return _loc4_;
      }
   }
}

