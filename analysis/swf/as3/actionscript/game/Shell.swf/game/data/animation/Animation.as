package game.data.animation
{
   import ash.core.Component;
   import ash.core.Entity;
   import game.data.animation.entity.RigAnimationData;
   
   public class Animation
   {
      
      public static const LABEL_BEGINNING:String = "beginning";
      
      public static const LABEL_ENDING:String = "ending";
      
      public static const LABEL_LOOP:String = "loop";
      
      public static const LABEL_TRIGGER:String = "trigger";
      
      public var components:Array;
      
      public var systems:Array;
      
      public var data:RigAnimationData;
      
      public var dataLoaded:Boolean = false;
      
      public function Animation()
      {
         super();
      }
      
      public function addComponentsTo(param1:Entity) : void
      {
      }
      
      public function init(param1:RigAnimationData) : void
      {
         this.data = param1;
         dataLoaded = true;
      }
      
      public function remove(param1:Entity) : void
      {
         var _loc2_:Component = null;
         var _loc3_:Class = null;
         var _loc4_:Number = NaN;
         if(components != null)
         {
            _loc4_ = 0;
            while(_loc4_ < components.length)
            {
               _loc3_ = components[_loc4_];
               _loc2_ = param1.get(_loc3_);
               if(_loc2_ != null)
               {
                  if(_loc2_.nodesAddedTo <= 1)
                  {
                     param1.remove(_loc3_);
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function reachedFrameLabel(param1:Entity, param2:String) : void
      {
      }
   }
}

