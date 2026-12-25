package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.geom.Point;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class SetSpatialAction extends ActionCommand
   {
      
      public var object:*;
      
      public var point:Point;
      
      public function SetSpatialAction(param1:*, param2:Point)
      {
         super();
         this.object = param1;
         this.point = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(object)
         {
            if(object is Entity)
            {
               Entity(object).get(Spatial).x = point.x;
               Entity(object).get(Spatial).y = point.y;
            }
            else
            {
               object.x = point.x;
               object.y = point.y;
            }
         }
         param1();
      }
   }
}

