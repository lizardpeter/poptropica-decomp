package game.components.entity
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   
   public class FollowClipInTimeline extends Component
   {
      
      public var clip:DisplayObject;
      
      public var offSet:Point;
      
      public var followRotation:Boolean;
      
      public var rotationOffset:Number;
      
      public var parent:Spatial;
      
      public function FollowClipInTimeline(param1:DisplayObject = null, param2:Point = null, param3:Spatial = null, param4:Boolean = false, param5:Number = 0)
      {
         super();
         this.clip = param1;
         this.offSet = param2;
         this.parent = param3;
         this.followRotation = param4;
         this.rotationOffset = param5;
         if(this.offSet == null)
         {
            this.offSet = new Point();
         }
         this.parent = param3;
      }
      
      public function offSetClipByParents() : void
      {
         var _loc1_:DisplayObjectContainer = clip.parent;
         while(_loc1_ != null)
         {
            if(_loc1_.name == "cameraContainer" || _loc1_["bitmapHits"] != null)
            {
               break;
            }
            offSet.x += _loc1_.x;
            offSet.y += _loc1_.y;
            _loc1_ = _loc1_.parent;
         }
      }
   }
}

