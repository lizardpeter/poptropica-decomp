package game.scenes.examples.dynamicBoatScene
{
   import ash.tools.ListIteratingSystem;
   import engine.components.Id;
   
   public class EntityGridSystem extends ListIteratingSystem
   {
      
      public function EntityGridSystem()
      {
         super(EntityGridElementNode,updateNode);
         super._defaultPriority = 15;
      }
      
      private function updateNode(node:EntityGridElementNode, time:Number) : void
      {
         var element:EntityGridElement = node.entityGridElement;
         if(element.show == node.sleep.sleeping)
         {
            element.show = !element.show;
            trace("show : " + element.show + " : " + node.entity.get(Id).id);
            if(element.show)
            {
               element.creator.show(node);
            }
            else
            {
               element.creator.hide(node);
            }
         }
      }
   }
}

