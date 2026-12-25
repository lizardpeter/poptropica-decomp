package game.systems.timeline
{
   import flash.display.Bitmap;
   import game.data.BitmapFrameData;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.timeline.BitmapSequenceNode;
   import game.systems.GameSystem;
   
   public class BitmapSequenceSystem extends GameSystem
   {
      
      public function BitmapSequenceSystem()
      {
         super(BitmapSequenceNode,updateNode,nodeAdded);
         super._defaultPriority = 6;
         super.fixedTimestep = FixedTimestep.ANIMATION_TIME;
         super.linkedUpdate = "animation";
      }
      
      public function updateNode(param1:BitmapSequenceNode, param2:Number) : void
      {
         var _loc3_:BitmapFrameData = null;
         var _loc4_:Bitmap = null;
         var _loc5_:int = param1.timeline.currentIndex + 1;
         if(param1.bitmapTimeline.frame != _loc5_)
         {
            param1.bitmapTimeline.frame = _loc5_;
            _loc3_ = param1.sequence.getFrameData(_loc5_);
            _loc4_ = param1.bitmapTimeline.bitmap;
            _loc4_.bitmapData = _loc3_.data;
            _loc4_.x = _loc3_.x;
            _loc4_.y = _loc3_.y;
         }
      }
      
      public function nodeAdded(param1:BitmapSequenceNode) : void
      {
         var _loc4_:int = param1.timeline.currentIndex + 1;
         param1.bitmapTimeline.frame = _loc4_;
         var _loc2_:BitmapFrameData = param1.sequence.getFrameData(_loc4_);
         var _loc3_:Bitmap = param1.bitmapTimeline.bitmap;
         _loc3_.bitmapData = _loc2_.data;
         _loc3_.x = _loc2_.x;
         _loc3_.y = _loc2_.y;
      }
   }
}

