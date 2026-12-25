package game.systems.ui
{
   import ash.tools.ListIteratingSystem;
   import game.components.timeline.Timeline;
   import game.components.ui.Button;
   import game.components.ui.ToolTipActive;
   import game.nodes.ui.ButtonNode;
   
   public class ButtonSystem extends ListIteratingSystem
   {
      
      public static const SELECTED:String = "selected";
      
      public static const DISABLED:String = "disabled";
      
      public function ButtonSystem()
      {
         super(ButtonNode,updateNode);
         super._defaultPriority = 3;
      }
      
      private function updateNode(param1:ButtonNode, param2:Number) : void
      {
         var _loc4_:String = null;
         var _loc3_:Button = param1.button;
         var _loc5_:Timeline = param1.timeline;
         if(_loc3_.active)
         {
            if(_loc3_.invalidate)
            {
               _loc4_ = "";
               if(_loc3_.isSelected)
               {
                  _loc4_ = "selected_";
               }
               if(_loc3_._disableInvalidate)
               {
                  if(_loc3_.isDisabled)
                  {
                     _loc3_.active = false;
                     _loc5_.gotoAndStop(_loc4_ + "disabled");
                     if(param1.toolTip)
                     {
                        param1.entity.remove(ToolTipActive);
                     }
                     return;
                  }
                  if(param1.toolTip)
                  {
                     param1.entity.add(new ToolTipActive());
                  }
                  _loc3_._disableInvalidate = false;
               }
               _loc5_.gotoAndStop(_loc4_ + _loc3_.currentState);
               _loc3_.invalidate = false;
            }
         }
      }
   }
}

