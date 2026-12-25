package game.systems.ui
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Display;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.nodes.ui.TabBarNode;
   
   public class TabBarSystem extends ListIteratingSystem
   {
      
      public static const SELECTED:String = "selected";
      
      public static const DISABLED:String = "disabled";
      
      public function TabBarSystem()
      {
         super(TabBarNode,updateNode);
         super._defaultPriority = 3;
      }
      
      private function updateNode(param1:TabBarNode, param2:Number) : void
      {
         var _loc4_:Entity = null;
         var _loc3_:Entity = null;
         var _loc7_:MovieClip = null;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         if(param1.tabBar.inTransition)
         {
            _loc4_ = param1.children.children[0];
            if(_loc4_.get(Timeline).frameAdvance)
            {
               _loc3_ = _loc4_;
               _loc5_ = param1.children.children.length;
               _loc6_ = 1;
               while(_loc6_ < _loc5_)
               {
                  _loc4_ = param1.children.children[_loc6_];
                  _loc7_ = MovieClip(_loc3_.get(Display).displayObject);
                  _loc4_.get(Display).displayObject.x = _loc7_.x + _loc7_.width;
                  _loc3_ = _loc4_;
                  _loc6_++;
               }
            }
         }
      }
   }
}

