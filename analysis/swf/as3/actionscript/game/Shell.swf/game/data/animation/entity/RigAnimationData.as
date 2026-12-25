package game.data.animation.entity
{
   import flash.utils.Dictionary;
   import game.data.animation.FrameData;
   
   public class RigAnimationData
   {
      
      public var name:String;
      
      public var duration:int;
      
      public var noEnd:Boolean = false;
      
      public var frames:Vector.<FrameData>;
      
      private var _parts:Dictionary;
      
      public function RigAnimationData()
      {
         super();
         _parts = new Dictionary(true);
         frames = new Vector.<FrameData>();
      }
      
      public function addPart(param1:PartAnimationData) : void
      {
         _parts[param1.name] = param1;
      }
      
      public function getPart(param1:String) : PartAnimationData
      {
         return _parts[param1];
      }
      
      public function getLabelIndex(param1:String) : int
      {
         var _loc2_:FrameData = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < frames.length)
         {
            _loc2_ = frames[_loc3_];
            if(_loc2_.label == param1)
            {
               return _loc2_.index;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function get parts() : Dictionary
      {
         return _parts;
      }
   }
}

