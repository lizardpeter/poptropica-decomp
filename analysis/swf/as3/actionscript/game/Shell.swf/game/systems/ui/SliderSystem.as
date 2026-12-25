package game.systems.ui
{
   import game.data.motion.time.FixedTimestep;
   import game.nodes.ui.SliderNode;
   import game.systems.GameSystem;
   import game.util.Utils;
   
   public class SliderSystem extends GameSystem
   {
      
      public function SliderSystem()
      {
         super(SliderNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         this._defaultPriority = 10;
      }
      
      private function updateNode(param1:SliderNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         switch(param1.draggable.axis)
         {
            case "x":
               _loc4_ = param1.bounds.box.left;
               _loc5_ = param1.bounds.box.right;
               if(param1.edge)
               {
                  _loc4_ -= param1.edge.rectangle.left;
                  _loc5_ -= param1.edge.rectangle.right;
               }
               if(param1.slider.inverse)
               {
                  _loc3_ = _loc4_;
                  _loc4_ = _loc5_;
                  _loc5_ = _loc3_;
               }
               if(param1.draggable._active)
               {
                  param1.ratio.decimal = Utils.toDecimal(param1.spatial.x,_loc4_,_loc5_);
               }
               else
               {
                  param1.spatial.x = Utils.fromDecimal(param1.ratio.decimal,_loc4_,_loc5_);
               }
               break;
            case "y":
               _loc4_ = param1.bounds.box.top;
               _loc5_ = param1.bounds.box.bottom;
               if(param1.edge)
               {
                  _loc4_ -= param1.edge.rectangle.top;
                  _loc5_ -= param1.edge.rectangle.bottom;
               }
               if(param1.slider.inverse)
               {
                  _loc3_ = _loc4_;
                  _loc4_ = _loc5_;
                  _loc5_ = _loc3_;
               }
               if(param1.draggable._active)
               {
                  param1.ratio.decimal = Utils.toDecimal(param1.spatial.y,_loc4_,_loc5_);
               }
               else
               {
                  param1.spatial.y = Utils.fromDecimal(param1.ratio.decimal,_loc4_,_loc5_);
               }
         }
      }
   }
}

